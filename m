From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] terraform.tests.terraform_plugins_test: test chaining
Date: Fri, 06 Nov 2026 09:48:48 +0000
Message-ID: <583948.patch.8e27d908f5fa@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/8e27d908f5fae6622ef771151e5dbc5882b6202f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/te/terraform/package.nix | 29 ++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index f2f2006eea5c..f0a039f910f8 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -92,9 +92,36 @@ let
   terraform_plugins_test =
     let
       mainTf = writeText "main.tf" ''
+        terraform {
+          required_providers {
+            random = {
+              source  = "hashicorp/random"
+            }
+            local = {
+              source  = "hashicorp/local"
+            }
+          }
+        }
+
         resource "random_id" "test" {}
+        resource "local_file" "test2" {}
       '';
-      terraform = (pluggable package).withPlugins (p: [ p.hashicorp_random ]);
+      terraform =
+        ((pluggable package).withPlugins (
+          p:
+          # If hashicorp_random were to be bundled by default and then
+          # null-ed out in the package set, this test would need to switch
+          # to a different provider.
+          assert lib.isDerivation p.hashicorp_random;
+          [ p.hashicorp_random ]
+        )).withPlugins
+          (
+            p:
+            assert lib.isDerivation p.hashicorp_local;
+            [
+              p.hashicorp_local
+            ]
+          );
       test = runCommand "terraform-plugin-test" { buildInputs = [ terraform ]; } ''
         set -e
         # make it fail outside of sandbox
