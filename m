From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pricehist: 1.4.7 -> 1.4.14
Date: Mon, 03 Nov 2025 10:47:00 +0000
Message-ID: <458066.patch.77403f189b17@nixpkgs.nixlore.dev>
In-Reply-To: <458066@nixpkgs.nixlore.dev>
References: <458066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458066/commits/77403f189b170b1b5a395db81d22b42b5a26a349
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index 00ed59849993..da36ed23a92d 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pricehist";
-  version = "1.4.7";
+  version = "1.4.14";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "chrisberkhout";
     repo = "pricehist";
     tag = version;
-    hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
+    hash = "sha256-BnyoSYVjs2odnOzSpvgMF860PDkz7tPNnM0s3Fep5G0=";
   };
 
   dependencies = with python3Packages; [
@@ -23,6 +23,10 @@ python3Packages.buildPythonApplication rec {
     curlify
   ];
 
+  pythonRelaxDeps = [
+    "lxml"
+  ];
+
   build-system = with python3Packages; [
     poetry-core
   ];
