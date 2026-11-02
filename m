From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 17:58:44 +0000
Message-ID: <582335.patch.82dad3214423@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335/commits/82dad3214423af8f50500aa7eccd01edd67acdfa
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the existing Chromium package so browser security updates do not
depend on T3 Code releases or a separately maintained binary pin.
Remove the private Chrome for Testing derivation and its version check.

Keep setup and rendering on the same browser, with AppArmor matching
Chromium's canonical executable. Add a VM regression test for setup with
empty and stale caches, and for rendering with the sandbox enabled.

T3 Code's screenshot, layout measurement, and Playwright incognito and
persistent contexts work with Chromium 156.0.8078.79. The full package
build and both the regression and AppArmor VM checks pass.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/t3/t3code/browser-test.nix |  51 ++++++++++
 pkgs/by-name/t3/t3code/browser.nix      | 121 ------------------------
 pkgs/by-name/t3/t3code/unwrapped.nix    |  25 +++--
 3 files changed, 66 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/browser-test.nix
 delete mode 100644 pkgs/by-name/t3/t3code/browser.nix

diff --git a/pkgs/by-name/t3/t3code/browser-test.nix b/pkgs/by-name/t3/t3code/browser-test.nix
new file mode 100644
index 000000000000..f53369513f97
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/browser-test.nix
@@ -0,0 +1,51 @@
+{
+  browser,
+  lib,
+  t3code,
+  testers,
+  writeShellScript,
+}:
+let
+  staleBrowser = writeShellScript "stale-t3code-browser" ''
+    touch /tmp/stale-browser-executed
+    echo 'error while loading shared libraries: libstale-browser.so' >&2
+    exit 127
+  '';
+in
+testers.runNixOSTest {
+  name = "t3code-browser";
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ t3code ];
+      users.users.browser.isNormalUser = true;
+      fonts.fontconfig.enable = true;
+      fonts.packages = [ pkgs.dejavu_fonts ];
+    };
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("setup recognizes the browser with an empty cache"):
+        output = machine.succeed("runuser -u browser -- t3 browser setup")
+        assert "This host is ready for T3's browser." in output
+
+    with subtest("setup ignores stale downloaded browsers"):
+        machine.succeed(
+            "install -D -m755 ${staleBrowser} "
+            "/home/browser/.t3/tools/chrome-headless-shell/linux64/old/chrome-headless-shell"
+        )
+        output = machine.succeed("runuser -u browser -- t3 browser setup")
+        assert "This host is ready for T3's browser." in output
+        machine.fail("test -e /tmp/stale-browser-executed")
+
+    with subtest("the browser renders with its sandbox enabled"):
+        output = machine.succeed(
+            "runuser -u browser -- timeout 30s ${lib.getExe browser} "
+            "--headless=new --disable-gpu --screenshot=/tmp/browser.png --dump-dom "
+            "'data:text/html,<h1>t3code-browser-ok</h1>'"
+        )
+        assert "t3code-browser-ok" in output
+        machine.succeed("test -s /tmp/browser.png")
+  '';
+}
diff --git a/pkgs/by-name/t3/t3code/browser.nix b/pkgs/by-name/t3/t3code/browser.nix
deleted file mode 100644
index ce8b3f43953a..000000000000
--- a/pkgs/by-name/t3/t3code/browser.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  alsa-lib,
-  at-spi2-atk,
-  autoPatchelfHook,
-  dbus,
-  expat,
-  fetchurl,
-  glib,
-  libgbm,
-  libx11,
-  libxcb,
-  libxcomposite,
-  libxdamage,
-  libxext,
-  libxfixes,
-  libxkbcommon,
-  libxrandr,
-  nspr,
-  nss,
-  stdenv,
-  systemdLibs,
-  testers,
-  unzip,
-}:
-
-let
-  # Must match VERSION and ARCHIVES in apps/server/src/preview/PreviewBrowser.ts;
-  # update it with each t3code bump.
-  archives = {
-    x86_64-linux = {
-      platform = "linux64";
-      sha256 = "a313da592261ff1e342c1e507d315f25b1809006c0508f77ce86151d464d4ccb";
-    };
-    aarch64-linux = {
-      platform = "linux-arm64";
-      sha256 = "dca11213d2e0b1db52141edd9f92ec423fd52ca25715846790d84fa1d5d16e8a";
-    };
-  };
-  archive =
-    archives.${stdenv.hostPlatform.system}
-      or (throw "chrome-headless-shell: unsupported system ${stdenv.hostPlatform.system}");
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "t3code-browser";
-  version = "156.0.8078.70";
-  strictDeps = true;
-
-  src = fetchurl {
-    url = "https://storage.googleapis.com/chrome-for-testing-public/${finalAttrs.version}/${archive.platform}/chrome-headless-shell-${archive.platform}.zip";
-    inherit (archive) sha256;
-  };
-
-  nativeBuildInputs = [
-    unzip
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    dbus
-    expat
-    glib
-    libgbm
-    libx11
-    libxcb
-    libxcomposite
-    libxdamage
-    libxext
-    libxfixes
-    libxkbcommon
-    libxrandr
-    nspr
-    nss
-    systemdLibs
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/libexec/t3code-browser" "$out/bin"
-    cp -R . "$out/libexec/t3code-browser"
-    ln -s "$out/libexec/t3code-browser/chrome-headless-shell" "$out/bin/chrome-headless-shell"
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit (archive) platform;
-    inherit archives;
-    tests.render = testers.runNixOSTest {
-      name = "t3code-browser";
-      nodes.machine = {
-        environment.systemPackages = [ finalAttrs.finalPackage ];
-        users.users.browser.isNormalUser = true;
-      };
-      testScript = ''
-        machine.start()
-        machine.wait_for_unit("multi-user.target")
-        output = machine.succeed(
-            "runuser -u browser -- timeout 30s chrome-headless-shell "
-            "--disable-gpu --screenshot=/tmp/browser.png --dump-dom "
-            "'data:text/html,<h1>t3code-browser-ok</h1>'"
-        )
-        assert "t3code-browser-ok" in output
-        machine.succeed("test -s /tmp/browser.png")
-      '';
-    };
-  };
-
-  meta = {
-    description = "Chrome for Testing headless shell pinned by T3 Code";
-    homepage = "https://googlechromelabs.github.io/chrome-for-testing/";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.otavio ];
-    mainProgram = "chrome-headless-shell";
-    platforms = lib.attrNames archives;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-})
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 6ce133496419..a39b278f5ed8 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,6 +1,7 @@
 {
   callPackage,
   cctools,
+  chromium,
   copyDesktopItems,
   electron_44,
   fetchFromGitHub,
@@ -34,9 +35,12 @@ stdenv.mkDerivation (
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
     pnpm = pnpm_12;
-    browser = callPackage ./browser.nix { };
-    browserProfileName = "t3-nix-${builtins.baseNameOf (toString browser)}";
-    withBrowser = lib.meta.availableOn stdenv.hostPlatform browser;
+    browser = chromium;
+    browserProfileName = "t3-nix-${builtins.baseNameOf (toString browser.browser)}";
+    withBrowser = lib.elem stdenv.hostPlatform.system [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     desktopIcon =
       if stdenv.hostPlatform.isDarwin then
         "assets/prod/black-macos-1024.png"
@@ -67,11 +71,6 @@ stdenv.mkDerivation (
         .generated/third-party-licenses/spdx/v3.28.0
     ''
     + lib.optionalString withBrowser ''
-      if ! grep -Fq 'const VERSION = "${browser.version}";' apps/server/src/preview/PreviewBrowser.ts; then
-        echo "Update browser.nix to match PreviewBrowser.ts before updating T3 Code." >&2
-        exit 1
-      fi
-
       substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
         --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
                        'const executable = "${lib.getExe browser}";'
@@ -81,7 +80,7 @@ stdenv.mkDerivation (
       substituteInPlace apps/server/src/preview/PreviewBrowserHost.ts \
         --replace-fail 't3-chrome-headless-shell' '${browserProfileName}' \
         --replace-fail '/**/tools/chrome-headless-shell/*/*/chrome-headless-shell' \
-                       '${browser}/libexec/t3code-browser/chrome-headless-shell'
+                       '${browser.browser}/libexec/chromium/chromium'
 
       substituteInPlace apps/server/src/cli/browser.ts \
         --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
@@ -255,7 +254,13 @@ stdenv.mkDerivation (
         extraArgs = [ "--use-github-releases" ];
       };
     }
-    // lib.optionalAttrs withBrowser { inherit browser; };
+    // lib.optionalAttrs withBrowser {
+      inherit browser;
+      tests.browser = callPackage ./browser-test.nix {
+        inherit browser;
+        t3code = finalAttrs.finalPackage;
+      };
+    };
 
     meta = {
       description = "Minimal web GUI for coding agents";
