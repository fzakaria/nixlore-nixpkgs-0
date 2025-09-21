From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] terraform-docs: add passthru.tests.version
Date: Sun, 21 Sep 2025 19:52:35 +0000
Message-ID: <445041.patch.54831fe05938@nixpkgs.nixlore.dev>
In-Reply-To: <445041@nixpkgs.nixlore.dev>
References: <445041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445041/commits/54831fe0593859e9fad5e49225e8a86d6289efd7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-docs/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
index 05f044413b5f..3ac7b2c25094 100644
--- a/pkgs/by-name/te/terraform-docs/package.nix
+++ b/pkgs/by-name/te/terraform-docs/package.nix
@@ -7,16 +7,17 @@
   buildGo124Module,
   fetchFromGitHub,
   installShellFiles,
+  testers,
 }:
 
-buildGo124Module rec {
+buildGo124Module (finalAttrs: {
   pname = "terraform-docs";
   version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "terraform-docs";
     repo = "terraform-docs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DiKoYAe7vcNy35ormKHYZcZrGK/MEb6VmcHWPgrbmUg=";
   };
 
@@ -40,6 +41,11 @@ buildGo124Module rec {
     installShellCompletion terraform-docs.{bash,fish,zsh}
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    version = "v${finalAttrs.version}";
+  };
+
   meta = with lib; {
     description = "Utility to generate documentation from Terraform modules in various output formats";
     mainProgram = "terraform-docs";
@@ -47,4 +53,4 @@ buildGo124Module rec {
     license = licenses.mit;
     maintainers = with maintainers; [ zimbatm ];
   };
-}
+})
