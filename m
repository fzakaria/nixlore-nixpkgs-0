From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] t3code: package the pinned Linux preview browser
Date: Mon, 02 Nov 2026 17:58:42 +0000
Message-ID: <582335.patch.d8eb16646d94@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335/commits/d8eb16646d941391e352a79ade197f88f166bf47
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The runtime download has an FHS interpreter and cannot launch on NixOS
without nix-ld or manual patching. Package the Chrome for Testing shell
pinned by T3 Code and fix its ELF interpreter and library paths at build
time. Redirect the installed-browser lookup to that store executable.

Expose the browser through passthru and check the upstream version pin
when patching T3 Code, so release updates cannot silently use a different
browser. Add a NixOS VM test that renders a page and saves a screenshot
as a normal user with Chrome's sandbox enabled.

The browser derivation is based on OSSystems/t3code-nix, with the store
layout and integration adapted for nixpkgs.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/t3/t3code/browser.nix   | 121 +++++++++++++++++++++++++++
 pkgs/by-name/t3/t3code/unwrapped.nix |  16 +++-
 2 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/t3/t3code/browser.nix

diff --git a/pkgs/by-name/t3/t3code/browser.nix b/pkgs/by-name/t3/t3code/browser.nix
new file mode 100644
index 000000000000..ce8b3f43953a
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/browser.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  alsa-lib,
+  at-spi2-atk,
+  autoPatchelfHook,
+  dbus,
+  expat,
+  fetchurl,
+  glib,
+  libgbm,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  stdenv,
+  systemdLibs,
+  testers,
+  unzip,
+}:
+
+let
+  # Must match VERSION and ARCHIVES in apps/server/src/preview/PreviewBrowser.ts;
+  # update it with each t3code bump.
+  archives = {
+    x86_64-linux = {
+      platform = "linux64";
+      sha256 = "a313da592261ff1e342c1e507d315f25b1809006c0508f77ce86151d464d4ccb";
+    };
+    aarch64-linux = {
+      platform = "linux-arm64";
+      sha256 = "dca11213d2e0b1db52141edd9f92ec423fd52ca25715846790d84fa1d5d16e8a";
+    };
+  };
+  archive =
+    archives.${stdenv.hostPlatform.system}
+      or (throw "chrome-headless-shell: unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "t3code-browser";
+  version = "156.0.8078.70";
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://storage.googleapis.com/chrome-for-testing-public/${finalAttrs.version}/${archive.platform}/chrome-headless-shell-${archive.platform}.zip";
+    inherit (archive) sha256;
+  };
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    dbus
+    expat
+    glib
+    libgbm
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    systemdLibs
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/libexec/t3code-browser" "$out/bin"
+    cp -R . "$out/libexec/t3code-browser"
+    ln -s "$out/libexec/t3code-browser/chrome-headless-shell" "$out/bin/chrome-headless-shell"
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit (archive) platform;
+    inherit archives;
+    tests.render = testers.runNixOSTest {
+      name = "t3code-browser";
+      nodes.machine = {
+        environment.systemPackages = [ finalAttrs.finalPackage ];
+        users.users.browser.isNormalUser = true;
+      };
+      testScript = ''
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+        output = machine.succeed(
+            "runuser -u browser -- timeout 30s chrome-headless-shell "
+            "--disable-gpu --screenshot=/tmp/browser.png --dump-dom "
+            "'data:text/html,<h1>t3code-browser-ok</h1>'"
+        )
+        assert "t3code-browser-ok" in output
+        machine.succeed("test -s /tmp/browser.png")
+      '';
+    };
+  };
+
+  meta = {
+    description = "Chrome for Testing headless shell pinned by T3 Code";
+    homepage = "https://googlechromelabs.github.io/chrome-for-testing/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.otavio ];
+    mainProgram = "chrome-headless-shell";
+    platforms = lib.attrNames archives;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index e5f14a2a5268..59e405556212 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -1,4 +1,5 @@
 {
+  callPackage,
   cctools,
   copyDesktopItems,
   electron_44,
@@ -33,6 +34,8 @@ stdenv.mkDerivation (
     # Upstream package.json requires Node.js 26; the nixpkgs default is still 24.
     nodejs = nodejs_26;
     pnpm = pnpm_12;
+    browser = callPackage ./browser.nix { };
+    withBrowser = lib.meta.availableOn stdenv.hostPlatform browser;
     desktopIcon =
       if stdenv.hostPlatform.isDarwin then
         "assets/prod/black-macos-1024.png"
@@ -61,6 +64,16 @@ stdenv.mkDerivation (
       mkdir -p .generated/third-party-licenses/spdx/v3.28.0
       cp ${spdx-license-list-data.json}/json/details/*.json \
         .generated/third-party-licenses/spdx/v3.28.0
+    ''
+    + lib.optionalString withBrowser ''
+      if ! grep -Fq 'const VERSION = "${browser.version}";' apps/server/src/preview/PreviewBrowser.ts; then
+        echo "Update browser.nix to match PreviewBrowser.ts before updating T3 Code." >&2
+        exit 1
+      fi
+
+      substituteInPlace apps/server/src/preview/PreviewBrowser.ts \
+        --replace-fail 'const executable = path.join(installRoot, release.version, executableName);' \
+                       'const executable = "${lib.getExe browser}";'
     '';
 
     nativeBuildInputs = [
@@ -229,7 +242,8 @@ stdenv.mkDerivation (
         attrPath = "t3code.unwrapped";
         extraArgs = [ "--use-github-releases" ];
       };
-    };
+    }
+    // lib.optionalAttrs withBrowser { inherit browser; };
 
     meta = {
       description = "Minimal web GUI for coding agents";
