From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] opentofu.tests.opentofu_plugins_test: test chaining
Date: Fri, 06 Nov 2026 09:48:44 +0000
Message-ID: <583948.patch.b8eb787d1e29@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/b8eb787d1e2936c987146bca4f02e3f52de84e29
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 9d8f607f245e..10c76b4f6c2f 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -85,12 +85,31 @@ let
             random = {
               source  = "hashicorp/random"
             }
+            local = {
+              source  = "hashicorp/local"
+            }
           }
         }
 
         resource "random_id" "test" {}
+        resource "local_file" "test2" {}
       '';
-      opentofu = (pluggable package).withPlugins (p: [ p.hashicorp_random ]);
+      opentofu =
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
       test = runCommand "opentofu-plugin-test" { buildInputs = [ opentofu ]; } ''
         # make it fail outside of sandbox
         export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
