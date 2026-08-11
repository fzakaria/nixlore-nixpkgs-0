From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform_plugins_test: set pname and version
Date: Tue, 11 Aug 2026 08:15:39 +0000
Message-ID: <551391.patch.724ef954bb53@nixpkgs.nixlore.dev>
In-Reply-To: <551391@nixpkgs.nixlore.dev>
References: <551391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551391/commits/724ef954bb5316af7c81621d130a6151892b3052
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform/default.nix  | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index e6703411d595..3a420bf4f35e 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -220,14 +220,21 @@ rec {
         resource "random_id" "test" {}
       '';
       terraform = terraform_1.withPlugins (p: [ p.hashicorp_random ]);
-      test = runCommand "terraform-plugin-test" { buildInputs = [ terraform ]; } ''
-        set -e
-        # make it fail outside of sandbox
-        export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
-        cp ${mainTf} main.tf
-        terraform init
-        touch $out
-      '';
+      test =
+        runCommand "terraform-plugin-test"
+          {
+            pname = "terraform-plugin-test";
+            inherit (terraform) version;
+            buildInputs = [ terraform ];
+          }
+          ''
+            set -e
+            # make it fail outside of sandbox
+            export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
+            cp ${mainTf} main.tf
+            terraform init
+            touch $out
+          '';
     in
     test;
 
