From: "nanoknot" <nanoknot2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.checksumdir: fix build by switching to poetry-core
Date: Mon, 27 Jul 2026 19:39:06 +0000
Message-ID: <546402.patch.fa6a54554f83@nixpkgs.nixlore.dev>
In-Reply-To: <546402@nixpkgs.nixlore.dev>
References: <546402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546402/commits/fa6a54554f83deb28bd835fbb66d105c9908bfbc
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/checksumdir/default.nix        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
index ff3e3b9ffe5d..6c74b0edb939 100644
--- a/pkgs/development/python-modules/checksumdir/default.nix
+++ b/pkgs/development/python-modules/checksumdir/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  poetry-core,
 }:
 
 buildPythonPackage rec {
@@ -17,7 +17,18 @@ buildPythonPackage rec {
     hash = "sha256-rOHRJAK+Or8bwAtzpbINdnEjK3WQcU+4sEZI91tMvAk=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  # pyproject.toml specifies `[tool.poetry]` but doesn't specify `[build-system]`
+  postPatch = ''
+    cat >>pyproject.toml <<EOF
+
+    [build-system]
+    requires = ["poetry-core"]
+    build-backend = "poetry.core.masonry.api"
+
+    EOF
+  '';
+
+  build-system = [ poetry-core ];
 
   doCheck = false; # Package does not contain tests
   pythonImportsCheck = [ "checksumdir" ];
