From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/44] i3: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:50 +0000
Message-ID: <491803.patch.d6ae1aeff5da@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/d6ae1aeff5da40c68ce25df93ea11d71c5fee43b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/default.nix            | 171 ------------------
 pkgs/by-name/i3/i3/package.nix                | 171 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 171 insertions(+), 173 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/default.nix
 create mode 100644 pkgs/by-name/i3/i3/package.nix

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
deleted file mode 100644
index 7a2432747630..000000000000
--- a/pkgs/applications/window-managers/i3/default.nix
+++ /dev/null
@@ -1,171 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  pkg-config,
-  makeWrapper,
-  meson,
-  ninja,
-  installShellFiles,
-  libxcb,
-  libxcb-keysyms,
-  libxcb-util,
-  libxcb-wm,
-  xcbutilxrm,
-  libstartup_notification,
-  libx11,
-  pcre2,
-  libev,
-  yajl,
-  libxcb-cursor,
-  perl,
-  pango,
-  perlPackages,
-  libxkbcommon,
-  xorg-server,
-  xvfb-run,
-  xdotool,
-  xrandr,
-  setxkbmap,
-  which,
-  asciidoc,
-  xmlto,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  findXMLCatalogs,
-  nixosTests,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "i3";
-  version = "4.24";
-
-  src = fetchFromGitHub {
-    owner = "i3";
-    repo = "i3";
-    tag = finalAttrs.version;
-    hash = "sha256-2tuhfB/SMN+osCBfZtw/yDPhNNEhBH4Qo6dexpqVWYk=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-    meson
-    ninja
-    installShellFiles
-    perl
-    asciidoc
-    xmlto
-    docbook_xml_dtd_45
-    docbook_xsl
-    findXMLCatalogs
-  ];
-
-  mesonFlags = [
-    (lib.mesonBool "docs" true)
-    (lib.mesonBool "mans" true)
-  ];
-
-  buildInputs = [
-    libxcb
-    libxcb-keysyms
-    libxcb-util
-    libxcb-wm
-    xcbutilxrm
-    libxkbcommon
-    libstartup_notification
-    libx11
-    pcre2
-    libev
-    yajl
-    libxcb-cursor
-    perl
-    pango
-    perlPackages.AnyEventI3
-    perlPackages.X11XCB
-    perlPackages.IPCRun
-    perlPackages.ExtUtilsPkgConfig
-    perlPackages.InlineC
-  ];
-
-  postPatch = ''
-    patchShebangs .
-
-    # This testcase generates a Perl executable file with a shebang, and
-    # patchShebangs can't replace a shebang in the middle of a file.
-    if [ -f testcases/t/318-i3-dmenu-desktop.t ]; then
-      substituteInPlace testcases/t/318-i3-dmenu-desktop.t \
-        --replace-fail "#!/usr/bin/env perl" "#!${lib.getExe perl}"
-    fi
-  '';
-
-  # xvfb-run is available only on Linux
-  doCheck = stdenv.hostPlatform.isLinux;
-
-  nativeCheckInputs = lib.optionals finalAttrs.finalPackage.doCheck [
-    xorg-server
-    xvfb-run
-    xdotool
-    setxkbmap
-    xrandr
-    which
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    test_failed=
-    # "| cat" disables fancy progress reporting which makes the log unreadable.
-    ./complete-run.pl -p 1 --keep-xserver-output | cat || test_failed="complete-run.pl returned $?"
-    if [ -z "$test_failed" ]; then
-      # Apparently some old versions of `complete-run.pl` did not return a
-      # proper exit code, so check the log for signs of errors too.
-      grep -q '^not ok' latest/complete-run.log && test_failed="test log contains errors" ||:
-    fi
-    if [ -n "$test_failed" ]; then
-      echo "***** Error: $test_failed"
-      echo "===== Test log ====="
-      cat latest/complete-run.log
-      echo "===== End of test log ====="
-      false
-    fi
-
-    runHook postCheck
-  '';
-
-  postInstall = ''
-    wrapProgram "$out/bin/i3-save-tree" --prefix PERL5LIB ":" "$PERL5LIB"
-    for program in $out/bin/i3-sensible-*; do
-      sed -i 's/which/command -v/' $program
-    done
-
-    installManPage man/*.1
-  '';
-
-  separateDebugInfo = true;
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = {
-      inherit (nixosTests) i3wm;
-    };
-  };
-
-  meta = {
-    description = "Tiling window manager";
-    homepage = "https://i3wm.org";
-    maintainers = with lib.maintainers; [ fpletz ];
-    mainProgram = "i3";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-
-    longDescription = ''
-      A tiling window manager primarily targeted at advanced users and
-      developers. Based on a tree as data structure, supports tiling,
-      stacking, and tabbing layouts, handled dynamically, as well as
-      floating windows. Configured via plain text file. Multi-monitor.
-      UTF-8 clean.
-    '';
-  };
-})
diff --git a/pkgs/by-name/i3/i3/package.nix b/pkgs/by-name/i3/i3/package.nix
new file mode 100644
index 000000000000..7a2432747630
--- /dev/null
+++ b/pkgs/by-name/i3/i3/package.nix
@@ -0,0 +1,171 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  pkg-config,
+  makeWrapper,
+  meson,
+  ninja,
+  installShellFiles,
+  libxcb,
+  libxcb-keysyms,
+  libxcb-util,
+  libxcb-wm,
+  xcbutilxrm,
+  libstartup_notification,
+  libx11,
+  pcre2,
+  libev,
+  yajl,
+  libxcb-cursor,
+  perl,
+  pango,
+  perlPackages,
+  libxkbcommon,
+  xorg-server,
+  xvfb-run,
+  xdotool,
+  xrandr,
+  setxkbmap,
+  which,
+  asciidoc,
+  xmlto,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  findXMLCatalogs,
+  nixosTests,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "i3";
+  version = "4.24";
+
+  src = fetchFromGitHub {
+    owner = "i3";
+    repo = "i3";
+    tag = finalAttrs.version;
+    hash = "sha256-2tuhfB/SMN+osCBfZtw/yDPhNNEhBH4Qo6dexpqVWYk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    meson
+    ninja
+    installShellFiles
+    perl
+    asciidoc
+    xmlto
+    docbook_xml_dtd_45
+    docbook_xsl
+    findXMLCatalogs
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "docs" true)
+    (lib.mesonBool "mans" true)
+  ];
+
+  buildInputs = [
+    libxcb
+    libxcb-keysyms
+    libxcb-util
+    libxcb-wm
+    xcbutilxrm
+    libxkbcommon
+    libstartup_notification
+    libx11
+    pcre2
+    libev
+    yajl
+    libxcb-cursor
+    perl
+    pango
+    perlPackages.AnyEventI3
+    perlPackages.X11XCB
+    perlPackages.IPCRun
+    perlPackages.ExtUtilsPkgConfig
+    perlPackages.InlineC
+  ];
+
+  postPatch = ''
+    patchShebangs .
+
+    # This testcase generates a Perl executable file with a shebang, and
+    # patchShebangs can't replace a shebang in the middle of a file.
+    if [ -f testcases/t/318-i3-dmenu-desktop.t ]; then
+      substituteInPlace testcases/t/318-i3-dmenu-desktop.t \
+        --replace-fail "#!/usr/bin/env perl" "#!${lib.getExe perl}"
+    fi
+  '';
+
+  # xvfb-run is available only on Linux
+  doCheck = stdenv.hostPlatform.isLinux;
+
+  nativeCheckInputs = lib.optionals finalAttrs.finalPackage.doCheck [
+    xorg-server
+    xvfb-run
+    xdotool
+    setxkbmap
+    xrandr
+    which
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    test_failed=
+    # "| cat" disables fancy progress reporting which makes the log unreadable.
+    ./complete-run.pl -p 1 --keep-xserver-output | cat || test_failed="complete-run.pl returned $?"
+    if [ -z "$test_failed" ]; then
+      # Apparently some old versions of `complete-run.pl` did not return a
+      # proper exit code, so check the log for signs of errors too.
+      grep -q '^not ok' latest/complete-run.log && test_failed="test log contains errors" ||:
+    fi
+    if [ -n "$test_failed" ]; then
+      echo "***** Error: $test_failed"
+      echo "===== Test log ====="
+      cat latest/complete-run.log
+      echo "===== End of test log ====="
+      false
+    fi
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    wrapProgram "$out/bin/i3-save-tree" --prefix PERL5LIB ":" "$PERL5LIB"
+    for program in $out/bin/i3-sensible-*; do
+      sed -i 's/which/command -v/' $program
+    done
+
+    installManPage man/*.1
+  '';
+
+  separateDebugInfo = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) i3wm;
+    };
+  };
+
+  meta = {
+    description = "Tiling window manager";
+    homepage = "https://i3wm.org";
+    maintainers = with lib.maintainers; [ fpletz ];
+    mainProgram = "i3";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+
+    longDescription = ''
+      A tiling window manager primarily targeted at advanced users and
+      developers. Based on a tree as data structure, supports tiling,
+      stacking, and tabbing layouts, handled dynamically, as well as
+      floating windows. Configured via plain text file. Multi-monitor.
+      UTF-8 clean.
+    '';
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1315f6b51ac5..f41ea6c65ba7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3 = callPackage ../applications/window-managers/i3 { };
-
   i3-auto-layout = callPackage ../applications/window-managers/i3/auto-layout.nix { };
 
   i3-rounded = callPackage ../applications/window-managers/i3/rounded.nix { };
