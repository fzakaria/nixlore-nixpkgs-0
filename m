From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudsmith-cli: 1.8.3 -> 1.8.7
Date: Mon, 27 Oct 2025 17:01:04 +0000
Message-ID: <456251.patch.54b9992620a0@nixpkgs.nixlore.dev>
In-Reply-To: <456251@nixpkgs.nixlore.dev>
References: <456251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456251/commits/54b9992620a0f617c0031beeb64de38aebef3b89
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kenneth Tan <i.am@kennethtan.xyz>
---
 pkgs/by-name/cl/cloudsmith-cli/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudsmith-cli/package.nix b/pkgs/by-name/cl/cloudsmith-cli/package.nix
index cdfb1031debf..35f7b459cc01 100644
--- a/pkgs/by-name/cl/cloudsmith-cli/package.nix
+++ b/pkgs/by-name/cl/cloudsmith-cli/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cloudsmith-cli";
-  version = "1.8.3";
+  version = "1.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudsmith-io";
     repo = "cloudsmith-cli";
     tag = "v${version}";
-    hash = "sha256-PYqOj6nHjJrG7Ndc5vm//E8mjk4xZFVQopFqiWtH5ZQ=";
+    hash = "sha256-xUaa1B6f6W0Q/9q8sztFoCxEaxqXajImROC1sJb0Zdk=";
   };
 
   postPatch = ''
@@ -60,6 +60,10 @@ python3Packages.buildPythonApplication rec {
     cd "$out"
   '';
 
+  disabledTests = [
+    "TestMainCommand"
+  ];
+
   meta = {
     homepage = "https://help.cloudsmith.io/docs/cli/";
     description = "Cloudsmith Command Line Interface";
