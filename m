From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knockknock: init at 4.0.3
Date: Mon, 30 Mar 2026 13:41:52 +0000
Message-ID: <505004.patch.9480e4276a0c@nixpkgs.nixlore.dev>
In-Reply-To: <505004@nixpkgs.nixlore.dev>
References: <505004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505004/commits/9480e4276a0c95a597df9029c5f7d688e8ed9e06
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/kn/knockknock/package.nix | 58 ++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/kn/knockknock/package.nix

diff --git a/pkgs/by-name/kn/knockknock/package.nix b/pkgs/by-name/kn/knockknock/package.nix
new file mode 100644
index 000000000000..18881c6ded39
--- /dev/null
+++ b/pkgs/by-name/kn/knockknock/package.nix
@@ -0,0 +1,58 @@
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
+  pname = "knockknock";
+  version = "4.0.3";
+
+  src = fetchurl {
+    url = "https://github.com/objective-see/KnockKnock/releases/download/v${finalAttrs.version}/KnockKnock_${finalAttrs.version}.zip";
+    hash = "sha256-HhNx/262LghmJmoHROkKo73GsizKBZmvvTMN31JmPGk=";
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
+    cp -R KnockKnock.app $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "knockknock-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/KnockKnock.app"
+      test -x "${finalAttrs.finalPackage}/Applications/KnockKnock.app/Contents/MacOS/KnockKnock"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS tool that enumerates persistently installed software (login items, launch daemons, extensions)";
+    homepage = "https://objective-see.org/products/knockknock.html";
+    changelog = "https://github.com/objective-see/KnockKnock/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/objective-see/KnockKnock/releases";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "KnockKnock";
+  };
+})
