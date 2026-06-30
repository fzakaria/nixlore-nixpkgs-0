From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qman: do version check
Date: Tue, 30 Jun 2026 12:24:57 +0000
Message-ID: <537030.patch.4e3b9ed8ccba@nixpkgs.nixlore.dev>
In-Reply-To: <537030@nixpkgs.nixlore.dev>
References: <537030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537030/commits/4e3b9ed8ccbaffd23db2d72cf7642a82b452ce0d
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qman/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/qm/qman/package.nix b/pkgs/by-name/qm/qman/package.nix
index dc3c90618df1..f686f7168a1b 100644
--- a/pkgs/by-name/qm/qman/package.nix
+++ b/pkgs/by-name/qm/qman/package.nix
@@ -17,6 +17,7 @@
   xz,
   cunit,
   nix-update-script,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -64,6 +65,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dconfigdir=${placeholder "out"}/etc/xdg/qman"
   ];
 
+  doInstallCheck = true;
+  versionCheckKeepEnvironment = [
+    "TERM"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
