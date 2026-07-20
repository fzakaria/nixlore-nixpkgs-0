From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vigra: use versionCheckHook
Date: Mon, 20 Jul 2026 17:04:35 +0000
Message-ID: <543910.patch.07b1575cf1de@nixpkgs.nixlore.dev>
In-Reply-To: <543910@nixpkgs.nixlore.dev>
References: <543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543910/commits/07b1575cf1de690c9393a92e294ed1bc5cabe4a9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigra/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
index b893097004b4..e6a95e4b037d 100644
--- a/pkgs/by-name/vi/vigra/package.nix
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -13,6 +13,7 @@
   libtiff,
   openexr,
   python3,
+  versionCheckHook,
   writeShellScript,
   jq,
   nix-update,
@@ -76,9 +77,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     moveToOutput bin/vigra-config "''${!outputDev}"
+    # In case python3 is available
     patchShebangs --build "''${!outputDev}/bin/vigra-config"
   '';
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  preInstallCheck = ''
+    vigraConfigInstallPath="''${!outputDev}/bin/vigra-config"
+    if command -v python3; then
+      # Take this opportunity to test vigra-config
+      versionCheckProgram=$vigraConfigInstallPath
+      versionCheckProgramArg=--version
+    else
+      versionCheckProgram=$(command -v cat)
+      versionCheckProgramArg=$vigraConfigInstallPath
+    fi
+  '';
+
   passthru = {
     doc =
       (finalAttrs.overrideAttrs (
