From: "Brandon Bennett" <bbennett@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudsmith-api: 1.8.7 -> 1.11.1
Date: Mon, 05 Jan 2026 19:20:52 +0000
Message-ID: <477246.patch.53d7bdb10dd8@nixpkgs.nixlore.dev>
In-Reply-To: <477246@nixpkgs.nixlore.dev>
References: <477246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477246/commits/53d7bdb10dd822b64d003a439cb59c00b185672a
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudsmith-cli/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cl/cloudsmith-cli/package.nix b/pkgs/by-name/cl/cloudsmith-cli/package.nix
index 35f7b459cc01..1de7de43f401 100644
--- a/pkgs/by-name/cl/cloudsmith-cli/package.nix
+++ b/pkgs/by-name/cl/cloudsmith-cli/package.nix
@@ -6,25 +6,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cloudsmith-cli";
-  version = "1.8.7";
+  version = "1.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloudsmith-io";
     repo = "cloudsmith-cli";
     tag = "v${version}";
-    hash = "sha256-xUaa1B6f6W0Q/9q8sztFoCxEaxqXajImROC1sJb0Zdk=";
+    hash = "sha256-uYtDzC21hSXiEHhIPn5EW5bfYvRR2OWv/R0qg1WZPrA=";
   };
 
-  postPatch = ''
-    # Fix compatibility with urllib3 >= 2.0 - method_whitelist renamed to allowed_methods
-    # https://github.com/cloudsmith-io/cloudsmith-cli/pull/148
-    substituteInPlace cloudsmith_cli/core/rest.py \
-      --replace-fail 'method_whitelist=False' 'allowed_methods=False'
-    substituteInPlace setup.py \
-      --replace-fail 'urllib3<2.0' 'urllib3'
-  '';
-
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
