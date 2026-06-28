From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rendercanvas: 2.5.2 -> 2.6.3
Date: Sun, 28 Jun 2026 17:43:36 +0000
Message-ID: <536378.patch.403c2bcec5ee@nixpkgs.nixlore.dev>
In-Reply-To: <536378@nixpkgs.nixlore.dev>
References: <536378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536378/commits/403c2bcec5ee70ffeb20361725a83a6618f3cdf0
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rendercanvas/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index 07eef09a597b..b6849b111c43 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -16,14 +16,14 @@
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.5.2";
+  version = "2.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-fOjiGNxEUVI+jddrwqrlBYT+CAMDQCIPNHwGonBH4Hk=";
+    hash = "sha256-gJyNj/FYT0NVyGiTnG++9uKZ/66n9mjNLBicvhazPqg=";
   };
 
   postPatch = ''
@@ -37,6 +37,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  dependencies = [ numpy ];
+
   nativeCheckInputs = [
     pytestCheckHook
     glfw
