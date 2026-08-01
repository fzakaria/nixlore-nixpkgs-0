From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocsinventory-agent: enable strictDeps, add versionCheckHook
Date: Sat, 01 Aug 2026 20:43:48 +0000
Message-ID: <548198.patch.04ff11476190@nixpkgs.nixlore.dev>
In-Reply-To: <548198@nixpkgs.nixlore.dev>
References: <548198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548198/commits/04ff1147619056d515301b6be4ce8fba35dd40cd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/oc/ocsinventory-agent/package.nix | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/oc/ocsinventory-agent/package.nix b/pkgs/by-name/oc/ocsinventory-agent/package.nix
index 324aa5a009c0..c93665b08a1e 100644
--- a/pkgs/by-name/oc/ocsinventory-agent/package.nix
+++ b/pkgs/by-name/oc/ocsinventory-agent/package.nix
@@ -1,24 +1,23 @@
 {
   lib,
   stdenv,
-  perlPackages,
-  fetchFromGitHub,
-  makeWrapper,
   coreutils,
   dmidecode,
+  fetchFromGitHub,
   findutils,
   inetutils,
   ipmitool,
   iproute2,
   lvm2,
+  makeWrapper,
+  nix-update-script,
+  nixosTests,
   nmap,
   pciutils,
+  perlPackages,
   usbutils,
   util-linux,
-  nixosTests,
-  testers,
-  ocsinventory-agent,
-  nix-update-script,
+  versionCheckHook,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -32,6 +31,8 @@ perlPackages.buildPerlPackage rec {
     hash = "sha256-BIR93ABiE3wzuw9Q0fZMm7ClKyDmsxE+UcPTYd6P7No=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs =
@@ -87,14 +88,11 @@ perlPackages.buildPerlPackage rec {
       wrapProgram $out/bin/ocsinventory-agent --prefix PATH : ${lib.makeBinPath runtimeDependencies}
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
-    tests = {
-      inherit (nixosTests) ocsinventory-agent;
-      version = testers.testVersion {
-        package = ocsinventory-agent;
-        command = "ocsinventory-agent --version";
-      };
-    };
+    tests.ocsinventory-agent = nixosTests.ocsinventory-agent;
     updateScript = nix-update-script { };
   };
 
