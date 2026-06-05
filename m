From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdap: modernize
Date: Fri, 05 Jun 2026 17:46:16 +0000
Message-ID: <528514.patch.30ce89ef3ea9@nixpkgs.nixlore.dev>
In-Reply-To: <528514@nixpkgs.nixlore.dev>
References: <528514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528514/commits/30ce89ef3ea9b44237aba32a24f14479fc375086
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdap/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rd/rdap/package.nix b/pkgs/by-name/rd/rdap/package.nix
index df45fc30ae99..4713875f843b 100644
--- a/pkgs/by-name/rd/rdap/package.nix
+++ b/pkgs/by-name/rd/rdap/package.nix
@@ -2,31 +2,39 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "rdap";
   version = "0.9.1";
-  vendorHash = "sha256-8b1EAnR8PkEAw9yLBqPKFeANJit0OCJG+fssAGR/iTk=";
 
   src = fetchFromGitHub {
     owner = "openrdap";
     repo = "rdap";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-FiaUyhiwKXZ3xnFPmdxb8bpbm5eRRFNDL3duOGDnc/A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FiaUyhiwKXZ3xnFPmdxb8bpbm5eRRFNDL3duOGDnc/A=";
   };
 
+  vendorHash = "sha256-8b1EAnR8PkEAw9yLBqPKFeANJit0OCJG+fssAGR/iTk=";
+
   doCheck = false;
 
   ldflags = [
     "-s"
-    "-w"
-    "-X \"github.com/openrdap/rdap.version=OpenRDAP ${finalAttrs.version}\""
+    "-X=github.com/openrdap/rdap.version=${finalAttrs.version}"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-h" ];
+
   meta = {
-    homepage = "https://www.openrdap.org/";
     description = "Command line client for the Registration Data Access Protocol (RDAP)";
+    homepage = "https://www.openrdap.org/";
+    changelog = "https://github.com/openrdap/rdap/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sebastianblunt ];
     mainProgram = "rdap";
