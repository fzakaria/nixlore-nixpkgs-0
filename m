From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reikey: init at 1.4.2
Date: Mon, 30 Mar 2026 14:13:04 +0000
Message-ID: <505018.patch.4008eebe1122@nixpkgs.nixlore.dev>
In-Reply-To: <505018@nixpkgs.nixlore.dev>
References: <505018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505018/commits/4008eebe11229ceb77489475822f3b9231314268
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/re/reikey/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/re/reikey/package.nix

diff --git a/pkgs/by-name/re/reikey/package.nix b/pkgs/by-name/re/reikey/package.nix
new file mode 100644
index 000000000000..966b81e12c5c
--- /dev/null
+++ b/pkgs/by-name/re/reikey/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+  runCommand,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "reikey";
+  version = "1.4.2";
+
+  # Upstream publishes installers on Bitbucket (no GitHub release assets).
+  src = fetchurl {
+    url = "https://bitbucket.org/objective-see/deploy/downloads/ReiKey_${finalAttrs.version}.zip";
+    hash = "sha256-zu4uzo3eHh2NSYql2Xgtv1pisySQNzLgipfeCGgRRGs=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -R "ReiKey Installer.app" $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "reikey-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/ReiKey Installer.app"
+      test -x "${finalAttrs.finalPackage}/Applications/ReiKey Installer.app/Contents/MacOS/ReiKey Installer"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS tool that detects keyboard event taps used for keylogging";
+    homepage = "https://objective-see.org/products/reikey.html";
+    changelog = "https://objective-see.org/products/changelogs/ReiKey.txt";
+    downloadPage = "https://objective-see.org/products/reikey.html";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "ReiKey Installer";
+  };
+})
