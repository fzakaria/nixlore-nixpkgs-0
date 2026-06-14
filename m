From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Sun, 14 Jun 2026 15:17:33 +0000
Message-ID: <531687.patch.3f19115a1924@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687/commits/3f19115a19248adb8787b1579d8f2ba674426f8e
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Mozc to the Bazel 9 based release. Normalize vendored
dependencies by removing Bazel repository markers and generated host Go
and Python toolchain repositories, and build protoc from source. This
keeps the vendor hash architecture-independent while retaining the
existing Emacs and optional IBus outputs.

Assisted-by: pi (OpenAI GPT-5.6-sol)
---
 .../mo/mozc/ibus-setup-mozc-jp.desktop        |   7 -
 pkgs/by-name/mo/mozc/package.nix              | 321 +++++++++++++-----
 2 files changed, 241 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop

diff --git a/pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop b/pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop
deleted file mode 100644
index fd12e537a676..000000000000
--- a/pkgs/by-name/mo/mozc/ibus-setup-mozc-jp.desktop
+++ /dev/null
@@ -1,7 +0,0 @@
-[Desktop Entry]
-Name=Mozc Setup
-Exec=@mozc@/lib/mozc/mozc_tool --mode=config_dialog
-Type=Application
-StartupNotify=true
-NoDisplay=true
-X-Desktop-File-Install-Version=0.27
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index a5d6cb619bc9..6ca099c81643 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -1,135 +1,296 @@
 {
   lib,
-  buildBazelPackage,
   fetchFromGitHub,
   qt6,
   pkg-config,
-  protobuf_27,
-  bazel_7,
+  bazel_9,
+  glib,
   ibus,
-  withIbus ? false,
   unzip,
   xdg-utils,
-  jp-zip-codes,
+  python3,
+  libglvnd,
+  stdenv,
+  writableTmpDirAsHomeHook,
+  makeDesktopItem,
+  copyDesktopItems,
+
+  withIbus ? false,
+
   dictionaries ? [ ],
   merge-ut-dictionaries,
 }:
-
 let
+  bazel = bazel_9;
+
   ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
-in
-buildBazelPackage rec {
+
   pname = "mozc";
-  version = "2.30.5544.102"; # make sure to update protobuf if needed
+  version = "3.35.6354";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "mozc";
-    tag = version;
-    hash = "sha256-w0bjoMmq8gL7DSehEG7cKqp5e4kNOXnCYLW31Zl9FRs=";
+    rev = "0136c35782536cb43d710575c311cd4185982738";
+    hash = "sha256-T7+DhHAH07ZY/AzQkth75A+Gy5oarMHKtG3l3XPYu6s=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
-    qt6.wrapQtAppsHook
+    bazel
+    copyDesktopItems
     pkg-config
+    python3
+    qt6.wrapQtAppsHook
     unzip
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
+    glib
+    ibus
+    libglvnd
     qt6.qtbase
-  ]
-  ++ lib.optional withIbus ibus;
+  ];
+
+  includePath = lib.makeIncludePath buildInputs;
+  libraryPath = lib.makeLibraryPath buildInputs;
+
+  bazelCommonArgs = [
+    "--config=oss_linux"
+    "--config=stable_channel"
+    "--config=release_build"
+    # Build protoc from source instead of downloading a host-platform binary.
+    "--@com_google_protobuf//bazel/flags:prefer_prebuilt_protoc=false"
+  ];
+
+  bazelArgs =
+    bazelCommonArgs
+    ++ [
+      "--action_env=C_INCLUDE_PATH=${includePath}"
+      "--action_env=CPLUS_INCLUDE_PATH=${includePath}"
+      "--action_env=LIBRARY_PATH=${libraryPath}"
+      "gui/tool:mozc_tool"
+      "server:mozc_server"
+      "unix/emacs:mozc_emacs_helper"
+    ]
+    ++ lib.optionals withIbus [
+      "renderer/qt:mozc_renderer"
+      "unix/ibus:ibus_mozc"
+    ];
+
+  bazelPythonConfig = ''
+    local_runtime_repo = use_repo_rule(
+        "@rules_python//python/local_toolchains:repos.bzl",
+        "local_runtime_repo",
+    )
+    local_runtime_toolchains_repo = use_repo_rule(
+        "@rules_python//python/local_toolchains:repos.bzl",
+        "local_runtime_toolchains_repo",
+    )
+
+    local_runtime_repo(
+        name = "local_python3",
+        interpreter_path = "python3",
+        on_failure = "fail",
+    )
+
+    local_runtime_toolchains_repo(
+        name = "local_toolchains",
+        runtimes = ["local_python3"],
+    )
+
+    register_toolchains("@local_toolchains//:all")
+  '';
+
+  # Run `bazel vendor`, then remove host-local Python repositories and
+  # sandbox-specific symlinks to keep the fixed output platform-independent.
+  mkVendorDeps =
+    {
+      pname,
+      src,
+      version,
+      nativeBuildInputs,
+      buildInputs,
+      bazelArgs,
+      hash,
+    }:
+    stdenv.mkDerivation (
+      lib.fetchers.normalizeHash { } {
+        pname = "${pname}-vendor";
+        inherit
+          src
+          version
+          nativeBuildInputs
+          buildInputs
+          hash
+          ;
+        outputHashMode = "recursive";
+
+        strictDeps = true;
+        __structuredAttrs = true;
+
+        env.USE_BAZEL_VERSION = bazel.version;
+        # Work around Bazel's username lookup with sandbox=false and auto-allocate-uids=true.
+        env.USER = "nixbld";
+
+        buildPhase = ''
+          runHook preBuild
+
+          cd src
 
-  dontAddBazelOpts = true;
-  removeRulesCC = false;
+          cat >> MODULE.bazel << EOF
+          ${bazelPythonConfig}
+          EOF
 
-  bazel = bazel_7;
+          bazel vendor --lockfile_mode=update --vendor_dir="$out/vendor_dir" ${lib.escapeShellArgs bazelArgs}
+          cp MODULE.bazel.lock "$out"
 
-  fetchAttrs = {
-    hash = "sha256-G05vlHiOJp4rvQBUj2ffRBuWBA/lpJju8CLiopYJckE=";
+          echo "removing platform-specific repository metadata..."
+          find "$out" -type l -lname '/*' -print -delete
+          find "$out" -xtype l -print -delete
+          find "$out/vendor_dir" -maxdepth 1 -type f -name '*.marker' -print -delete
+          rm -vrf \
+            "$out"/vendor_dir/*local_python3* \
+            "$out"/vendor_dir/*go_sdk+go_toolchains*
 
-    preInstall = ''
-      # Remove zip code data. It will be replaced with jp-zip-codes from nixpkgs
-      rm -rv "$bazelOut"/external/zip_code_{jigyosyo,ken_all}
-      # Remove references to buildInputs
-      rm -rv "$bazelOut"/external/{ibus,qt_linux}
-      # Remove reference to the host platform
-      rm -rv "$bazelOut"/external/host_platform
-    '';
+          runHook postBuild
+        '';
+        dontInstall = true;
+        dontFixup = true;
+        dontWrapQtApps = true;
+      }
+    );
+
+  setupBazelVendor = vendorDeps: ''
+    cat >> MODULE.bazel << EOF
+    ${bazelPythonConfig}
+    EOF
+
+    cp -r "${vendorDeps}"/* .
+    chmod -R u+w vendor_dir
+    # The local runtime otherwise generates scripts with /usr/bin/env shebangs.
+    substituteInPlace vendor_dir/rules_python*/python/private/local_runtime_repo_setup.bzl \
+      --replace-fail 'interpreter_path = interpreter_path,' \
+        'interpreter_path = interpreter_path, stub_shebang = "#!${lib.getExe python3}",'
+    patchShebangs --build vendor_dir
+    for dir in vendor_dir/*/; do
+      echo "pin(\"@@$(basename "$dir")\")"
+    done > vendor_dir/VENDOR.bazel
+  '';
+
+  # Vendor dependencies are shared by `mozc-server`, `ibus-mozc` and
+  # `emacs-mozc`.  These packages use the same upstream source and
+  # lockfile, so this vendors a superset of their dependencies. The
+  # `ibus` and `glib` dependencies are only used while fetching the
+  # vendor sources and will not appear in the output.
+  vendorDeps = mkVendorDeps {
+    inherit
+      pname
+      src
+      version
+      nativeBuildInputs
+      ;
+    buildInputs = buildInputs ++ [
+      glib
+      ibus
+    ];
+    bazelArgs = bazelArgs ++ [
+      "renderer/qt:mozc_renderer"
+      "unix/ibus:ibus_mozc"
+      "unix/emacs:mozc_emacs_helper"
+    ];
+    hash = "sha256-7qZhXZWxHqAxf6iv7yTX5m1Yjv4B5t4k7dxVJxl/5Q4=";
   };
+in
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    nativeBuildInputs
+    buildInputs
+    ;
 
-  bazelFlags = [
-    "--config"
-    "oss_linux"
-    "--compilation_mode"
-    "opt"
-  ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  bazelTargets = [
-    "unix/icons"
-    "gui/tool:mozc_tool"
-    "server:mozc_server"
-    "unix/emacs:mozc_emacs_helper"
-    "unix/emacs:mozc.el"
-    "renderer/qt:mozc_renderer"
-  ]
-  ++ lib.optionals withIbus [
-    "unix/ibus:gen_mozc_xml"
-    "unix/ibus:ibus_mozc"
-  ];
+  env.USE_BAZEL_VERSION = bazel.version;
+  # Work around Bazel's username lookup with sandbox=false and auto-allocate-uids=true.
+  env.USER = "nixbld";
 
   postPatch = ''
-    # replace protobuf with our own
-    rm -r src/third_party/protobuf
-    cp -r ${protobuf_27.src} src/third_party/protobuf
-    substituteInPlace src/config.bzl \
+    cd src
+
+    ${setupBazelVendor vendorDeps}
+
+    substituteInPlace config.bzl \
       --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open" \
       --replace-fail "/usr" "$out"
-    substituteInPlace src/WORKSPACE.bazel \
-      --replace-fail "https://www.post.japanpost.jp/zipcode/dl/kogaki/zip/ken_all.zip" "file://${jp-zip-codes}/ken_all.zip" \
-      --replace-fail "https://www.post.japanpost.jp/zipcode/dl/jigyosyo/zip/jigyosyo.zip" "file://${jp-zip-codes}/jigyosyo.zip"
-  '';
-
-  preConfigure = ''
-    cd src
   ''
   + lib.optionalString (dictionaries != [ ]) ''
     cat ${ut-dictionary}/mozcdic-ut.txt >> data/dictionary_oss/dictionary00.txt
   '';
 
-  buildAttrs.installPhase = ''
+  buildPhase = ''
+    runHook preBuild
+
+    # --action_env=HOME forwards the hook's HOME into Bazel actions with sandbox=false and auto-allocate-uids=true.
+    bazel build \
+      --action_env=HOME \
+      --lockfile_mode=error --vendor_dir=vendor_dir ${lib.escapeShellArgs bazelArgs}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
     runHook preInstall
 
-    install -Dm555 "bazel-bin/server/mozc_server"           "$out/lib/mozc/mozc_server"
-    install -Dm555 "bazel-bin/renderer/qt/mozc_renderer"    "$out/lib/mozc/mozc_renderer"
-    install -Dm555 "bazel-bin/gui/tool/mozc_tool"           "$out/lib/mozc/mozc_tool"
-    install -Dm555 "bazel-bin/unix/emacs/mozc_emacs_helper" "$out/bin/mozc_emacs_helper"
-    install -Dm444 "unix/emacs/mozc.el"                     "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"
-    install -d "$out/share/icons/mozc/"
-    unzip bazel-bin/unix/icons.zip -d "$out/share/icons/mozc/"
+    install -Dm555 bazel-bin/server/mozc_server "$out/lib/mozc/mozc_server"
+    install -Dm555 bazel-bin/gui/tool/mozc_tool "$out/lib/mozc/mozc_tool"
+    install -Dm555 bazel-bin/unix/emacs/mozc_emacs_helper "$out/bin/mozc_emacs_helper"
+    install -Dm444 unix/emacs/mozc.el "$out/share/emacs/site-lisp/emacs-mozc/mozc.el"
+  ''
+  + lib.optionalString withIbus ''
+    install -Dm555 bazel-bin/renderer/qt/mozc_renderer "$out/lib/mozc/mozc_renderer"
+    install -Dm555 bazel-bin/unix/ibus/ibus_mozc "$out/lib/ibus-mozc/ibus-engine-mozc"
+    install -Dm555 bazel-bin/unix/ibus/mozc.xml "$out/share/ibus/component/mozc.xml"
+
+    unzip bazel-bin/unix/icons.zip -d "$out/share/ibus-mozc/"
+    install -Dm444 data/images/product_icon_32bpp-128.png "$out/share/ibus-mozc/product_icon.png"
+    install -Dm444 data/images/icon.svg "$out/share/ibus-mozc/product_icon.svg"
   ''
-  + (lib.optionalString withIbus ''
-    install -Dm555 "bazel-bin/unix/ibus/ibus_mozc"          "$out/lib/ibus-mozc/ibus-engine-mozc"
-    install -Dm555 "bazel-bin/unix/ibus/mozc.xml"           "$out/share/ibus/component/mozc.xml"
-    install -d "$out/share/ibus-mozc/"
-    for icon in $out/share/icons/mozc/*.png
-    do
-      cp $icon $out/share/ibus-mozc/
-    done
-    mv $out/share/ibus-mozc/{mozc,product_icon}.png
-  '')
   + ''
-    # create a desktop file for gnome-control-center
-    # copied from ubuntu
-    mkdir -p $out/share/applications
-    cp ${./ibus-setup-mozc-jp.desktop} $out/share/applications/ibus-setup-mozc-jp.desktop
-    substituteInPlace $out/share/applications/ibus-setup-mozc-jp.desktop \
-      --replace-fail "@mozc@" "$out"
+    install -Dm444 ../LICENSE "$out/share/licenses/$pname/LICENSE"
 
     runHook postInstall
   '';
 
+  desktopItems = lib.optionals withIbus [
+    (makeDesktopItem {
+      name = "ibus-setup-mozc-jp";
+      desktopName = "Mozc Setup";
+      exec = "@out@/lib/mozc/mozc_tool --mode=config_dialog";
+      type = "Application";
+      startupNotify = true;
+      noDisplay = true;
+    })
+  ];
+
+  postFixup = lib.optionalString withIbus ''
+    substituteInPlace "$out/share/applications/ibus-setup-mozc-jp.desktop" \
+      --subst-var out
+  '';
+
+  passthru = {
+    inherit
+      vendorDeps
+      bazel
+      bazelCommonArgs
+      mkVendorDeps
+      setupBazelVendor
+      ;
+  };
   meta = {
     isIbusEngine = withIbus;
     description = "Japanese input method from Google";
