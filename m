From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: 0.12.0 -> 0.12.1
Date: Fri, 29 Aug 2025 23:27:26 +0000
Message-ID: <438426.patch.999819d7600d@nixpkgs.nixlore.dev>
In-Reply-To: <438426@nixpkgs.nixlore.dev>
References: <438426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438426/commits/999819d7600d49faa06171c86a93832058939f87
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ramalama/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index 6b7f1b37f0e0..eecbc8237420 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -13,14 +13,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ramalama";
-  version = "0.12.0";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "ramalama";
     tag = "v${version}";
-    hash = "sha256-Hozyf0yfB0XhxWeA3SS24BPfDDXYa2AXY8/gLh8ZFcU=";
+    hash = "sha256-BFJoM9MEprCdCANQntb4IIuWhtUXvCnK/mE7vOdf2PM=";
   };
 
   build-system = with python3.pkgs; [
@@ -28,8 +28,9 @@ python3.pkgs.buildPythonApplication rec {
     wheel
   ];
 
-  dependencies = [
-    python3.pkgs.argcomplete
+  dependencies = with python3.pkgs; [
+    argcomplete
+    pyyaml
   ];
 
   nativeBuildInputs = [
