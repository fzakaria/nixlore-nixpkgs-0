From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/43] input-remapper: migrate to by-name
Date: Mon, 11 May 2026 22:15:33 +0000
Message-ID: <519173.patch.21aa415f8345@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/21aa415f83453d2151155708c3b5486c99c075d8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/input-remapper/package.nix    | 185 +++++++++++++++++
 .../inputmethods/input-remapper/default.nix   | 192 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 185 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/by-name/in/input-remapper/package.nix
 delete mode 100644 pkgs/tools/inputmethods/input-remapper/default.nix

diff --git a/pkgs/by-name/in/input-remapper/package.nix b/pkgs/by-name/in/input-remapper/package.nix
new file mode 100644
index 000000000000..e30a691270e5
--- /dev/null
+++ b/pkgs/by-name/in/input-remapper/package.nix
@@ -0,0 +1,185 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gettext,
+  gtk3,
+  glib,
+  dbus,
+  gobject-introspection,
+  xmodmap,
+  procps,
+  gtksourceview4,
+  bash,
+  udevCheckHook,
+  versionCheckHook,
+  nixosTests,
+  # Change the default log level to debug for easier debugging of package issues
+  withDebugLogLevel ? false,
+  # Xmodmap is an optional dependency
+  # If you use Xmodmap to set keyboard mappings (or your DE does)
+  # it is required to correctly map keys
+  withXmodmap ? true,
+  # Some tests are flakey under high CPU load and could cause intermittent
+  # failures when building. Override this to true to run tests anyway
+  # See upstream issue: https://github.com/sezanzeb/input-remapper/issues/306
+  withDoCheck ? false,
+}:
+
+let
+  maybeXmodmap = lib.optional withXmodmap xmodmap;
+in
+(python3Packages.buildPythonApplication rec {
+  pname = "input-remapper";
+  version = "2.2.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "sezanzeb";
+    repo = "input-remapper";
+    tag = version;
+    hash = "sha256-MZO40Y8ym/lwHB8PETdtByAJb/UMMM6pRAAgAYao8UI=";
+  };
+
+  postPatch = ''
+    # fix FHS paths
+    substituteInPlace inputremapper/configs/data.py \
+      --replace-fail "/usr/share"  "$out/usr/share"
+  ''
+  + lib.optionalString withDebugLogLevel ''
+    # if debugging
+    substituteInPlace inputremapper/logger.py \
+      --replace-fail "logger.setLevel(logging.INFO)"  "logger.setLevel(logging.DEBUG)"
+  '';
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gettext # needed to build translations
+    gtk3
+    glib
+    gobject-introspection
+    python3Packages.pygobject3
+  ]
+  ++ maybeXmodmap;
+
+  dependencies = [
+    python3Packages.setuptools # needs pkg_resources
+    python3Packages.pygobject3
+    python3Packages.evdev
+    python3Packages.pkgconfig
+    python3Packages.pydantic
+    python3Packages.pydbus
+    gtksourceview4
+    python3Packages.psutil
+  ];
+
+  # buildPythonApplication maps nativeCheckInputs to nativeInstallCheckInputs.
+  nativeCheckInputs = [
+    udevCheckHook
+    versionCheckHook
+  ]
+  ++ lib.optionals withDoCheck [ python3Packages.psutil ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/input-remapper-control";
+
+  pythonImportsCheck = [
+    "evdev"
+    "inputremapper"
+  ];
+
+  postInstall = ''
+    substituteInPlace data/99-input-remapper.rules \
+      --replace-fail 'RUN+="/bin/input-remapper-control' "RUN+=\"$out/bin/input-remapper-control"
+    substituteInPlace data/input-remapper.service \
+      --replace-fail "ExecStart=/usr/bin/input-remapper-service" "ExecStart=$out/bin/input-remapper-service"
+    substituteInPlace data/input-remapper-autoload.desktop \
+      --replace-fail "bash" "${lib.getExe bash}"
+
+    install -m644 -D -t $out/share/applications/ data/*.desktop
+    install -m644 -D -t $out/share/polkit-1/actions/ data/input-remapper.policy
+    install -m644 -D data/99-input-remapper.rules $out/etc/udev/rules.d/99-input-remapper.rules
+    install -m644 -D data/input-remapper.service $out/lib/systemd/system/input-remapper.service
+    install -m644 -D data/input-remapper.policy $out/share/polkit-1/actions/input-remapper.policy
+    install -m644 -D data/inputremapper.Control.conf $out/etc/dbus-1/system.d/inputremapper.Control.conf
+    install -m644 -D data/input-remapper.svg $out/share/icons/hicolor/scalable/apps/input-remapper.svg
+    install -m644 -D -t $out/usr/share/input-remapper/ data/*
+
+    # Only install input-remapper prefixed binaries, we don't care about deprecated key-mapper ones
+    install -m755 -D -t $out/bin/ bin/input-remapper*
+  '';
+
+  # Custom test script, can't use plain pytest / pytestCheckHook
+  # We only run tests in the unit folder, integration tests require UI
+  # To allow tests which access the system and session DBUS to run, we start a dbus session
+  # and bind it to both the system and session buses
+  upstreamCheck = lib.optionalString withDoCheck ''
+    echo "<busconfig>
+      <type>session</type>
+      <listen>unix:tmpdir=$TMPDIR</listen>
+      <listen>unix:path=/build/system_bus_socket</listen>
+      <standard_session_servicedirs/>
+      <policy context=\"default\">
+        <!-- Allow everything to be sent -->
+        <allow send_destination=\"*\" eavesdrop=\"true\"/>
+        <!-- Allow everything to be received -->
+        <allow eavesdrop=\"true\"/>
+        <!-- Allow anyone to own anything -->
+        <allow own=\"*\"/>
+      </policy>
+    </busconfig>" > dbus.cfg
+    PATH=${
+      lib.makeBinPath (
+        [
+          dbus
+          procps
+        ]
+        ++ maybeXmodmap
+      )
+    }:$PATH \
+      USER="$(id -u -n)" \
+      DBUS_SYSTEM_BUS_ADDRESS=unix:path=/build/system_bus_socket \
+      ${dbus}/bin/dbus-run-session --config-file dbus.cfg \
+      python tests/test.py --start-dir unit
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    eval "$upstreamCheck"
+    runHook postInstallCheck
+  '';
+
+  # Nixpkgs 15.9.4.3. When using wrapGAppsHook3 with special derivers you can end up with double wrapped binaries.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix PATH : "${lib.makeBinPath maybeXmodmap}"
+    )
+  '';
+
+  passthru.tests = nixosTests.input-remapper;
+
+  meta = {
+    description = "Easy to use tool to change the mapping of your input device buttons";
+    homepage = "https://github.com/sezanzeb/input-remapper";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ LunNova ];
+    mainProgram = "input-remapper-gtk";
+  };
+}).overrideAttrs
+  (
+    final: prev: {
+      # Set in an override as buildPythonApplication doesn't yet support
+      # the `final:` arg yet from #119942 'overlay style overridable recursive attributes'
+      # this ensures the rev matches the input src's rev after overriding
+      # See https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/7 for more
+      # discussion
+      postPatch = prev.postPatch or "" + ''
+        # set revision for --version output
+        echo "COMMIT_HASH = '${final.src.rev}'" > inputremapper/commit_hash.py
+      '';
+    }
+  )
diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
deleted file mode 100644
index 6a27efe55775..000000000000
--- a/pkgs/tools/inputmethods/input-remapper/default.nix
+++ /dev/null
@@ -1,192 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pkgconfig,
-  wrapGAppsHook3,
-  gettext,
-  gtk3,
-  glib,
-  dbus,
-  gobject-introspection,
-  xmodmap,
-  pygobject3,
-  setuptools,
-  evdev,
-  pydantic,
-  pydbus,
-  psutil,
-  procps,
-  gtksourceview4,
-  bash,
-  udevCheckHook,
-  versionCheckHook,
-  nixosTests,
-  # Change the default log level to debug for easier debugging of package issues
-  withDebugLogLevel ? false,
-  # Xmodmap is an optional dependency
-  # If you use Xmodmap to set keyboard mappings (or your DE does)
-  # it is required to correctly map keys
-  withXmodmap ? true,
-  # Some tests are flakey under high CPU load and could cause intermittent
-  # failures when building. Override this to true to run tests anyway
-  # See upstream issue: https://github.com/sezanzeb/input-remapper/issues/306
-  withDoCheck ? false,
-}:
-
-let
-  maybeXmodmap = lib.optional withXmodmap xmodmap;
-in
-(buildPythonApplication rec {
-  pname = "input-remapper";
-  version = "2.2.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "sezanzeb";
-    repo = "input-remapper";
-    tag = version;
-    hash = "sha256-MZO40Y8ym/lwHB8PETdtByAJb/UMMM6pRAAgAYao8UI=";
-  };
-
-  postPatch = ''
-    # fix FHS paths
-    substituteInPlace inputremapper/configs/data.py \
-      --replace-fail "/usr/share"  "$out/usr/share"
-  ''
-  + lib.optionalString withDebugLogLevel ''
-    # if debugging
-    substituteInPlace inputremapper/logger.py \
-      --replace-fail "logger.setLevel(logging.INFO)"  "logger.setLevel(logging.DEBUG)"
-  '';
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gettext # needed to build translations
-    gtk3
-    glib
-    gobject-introspection
-    pygobject3
-  ]
-  ++ maybeXmodmap;
-
-  dependencies = [
-    setuptools # needs pkg_resources
-    pygobject3
-    evdev
-    pkgconfig
-    pydantic
-    pydbus
-    gtksourceview4
-    psutil
-  ];
-
-  # buildPythonApplication maps nativeCheckInputs to nativeInstallCheckInputs.
-  nativeCheckInputs = [
-    udevCheckHook
-    versionCheckHook
-  ]
-  ++ lib.optionals withDoCheck [ psutil ];
-
-  versionCheckProgram = "${placeholder "out"}/bin/input-remapper-control";
-
-  pythonImportsCheck = [
-    "evdev"
-    "inputremapper"
-  ];
-
-  postInstall = ''
-    substituteInPlace data/99-input-remapper.rules \
-      --replace-fail 'RUN+="/bin/input-remapper-control' "RUN+=\"$out/bin/input-remapper-control"
-    substituteInPlace data/input-remapper.service \
-      --replace-fail "ExecStart=/usr/bin/input-remapper-service" "ExecStart=$out/bin/input-remapper-service"
-    substituteInPlace data/input-remapper-autoload.desktop \
-      --replace-fail "bash" "${lib.getExe bash}"
-
-    install -m644 -D -t $out/share/applications/ data/*.desktop
-    install -m644 -D -t $out/share/polkit-1/actions/ data/input-remapper.policy
-    install -m644 -D data/99-input-remapper.rules $out/etc/udev/rules.d/99-input-remapper.rules
-    install -m644 -D data/input-remapper.service $out/lib/systemd/system/input-remapper.service
-    install -m644 -D data/input-remapper.policy $out/share/polkit-1/actions/input-remapper.policy
-    install -m644 -D data/inputremapper.Control.conf $out/etc/dbus-1/system.d/inputremapper.Control.conf
-    install -m644 -D data/input-remapper.svg $out/share/icons/hicolor/scalable/apps/input-remapper.svg
-    install -m644 -D -t $out/usr/share/input-remapper/ data/*
-
-    # Only install input-remapper prefixed binaries, we don't care about deprecated key-mapper ones
-    install -m755 -D -t $out/bin/ bin/input-remapper*
-  '';
-
-  # Custom test script, can't use plain pytest / pytestCheckHook
-  # We only run tests in the unit folder, integration tests require UI
-  # To allow tests which access the system and session DBUS to run, we start a dbus session
-  # and bind it to both the system and session buses
-  upstreamCheck = lib.optionalString withDoCheck ''
-    echo "<busconfig>
-      <type>session</type>
-      <listen>unix:tmpdir=$TMPDIR</listen>
-      <listen>unix:path=/build/system_bus_socket</listen>
-      <standard_session_servicedirs/>
-      <policy context=\"default\">
-        <!-- Allow everything to be sent -->
-        <allow send_destination=\"*\" eavesdrop=\"true\"/>
-        <!-- Allow everything to be received -->
-        <allow eavesdrop=\"true\"/>
-        <!-- Allow anyone to own anything -->
-        <allow own=\"*\"/>
-      </policy>
-    </busconfig>" > dbus.cfg
-    PATH=${
-      lib.makeBinPath (
-        [
-          dbus
-          procps
-        ]
-        ++ maybeXmodmap
-      )
-    }:$PATH \
-      USER="$(id -u -n)" \
-      DBUS_SYSTEM_BUS_ADDRESS=unix:path=/build/system_bus_socket \
-      ${dbus}/bin/dbus-run-session --config-file dbus.cfg \
-      python tests/test.py --start-dir unit
-  '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    eval "$upstreamCheck"
-    runHook postInstallCheck
-  '';
-
-  # Nixpkgs 15.9.4.3. When using wrapGAppsHook3 with special derivers you can end up with double wrapped binaries.
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-      --prefix PATH : "${lib.makeBinPath maybeXmodmap}"
-    )
-  '';
-
-  passthru.tests = nixosTests.input-remapper;
-
-  meta = {
-    description = "Easy to use tool to change the mapping of your input device buttons";
-    homepage = "https://github.com/sezanzeb/input-remapper";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ LunNova ];
-    mainProgram = "input-remapper-gtk";
-  };
-}).overrideAttrs
-  (
-    final: prev: {
-      # Set in an override as buildPythonApplication doesn't yet support
-      # the `final:` arg yet from #119942 'overlay style overridable recursive attributes'
-      # this ensures the rev matches the input src's rev after overriding
-      # See https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/7 for more
-      # discussion
-      postPatch = prev.postPatch or "" + ''
-        # set revision for --version output
-        echo "COMMIT_HASH = '${final.src.rev}'" > inputremapper/commit_hash.py
-      '';
-    }
-  )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc938698a3d3..1c4625f64588 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2514,8 +2514,6 @@ with pkgs;
 
   infisical = callPackage ../development/tools/infisical { };
 
-  input-remapper = python3Packages.callPackage ../tools/inputmethods/input-remapper { };
-
   internetarchive = with python3Packages; toPythonApplication internetarchive;
 
   iocextract = with python3Packages; toPythonApplication iocextract;
