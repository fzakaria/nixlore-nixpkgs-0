From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyslurm: fix build
Date: Sun, 08 Nov 2026 20:11:18 +0000
Message-ID: <585082.patch.609af70018b0@nixpkgs.nixlore.dev>
In-Reply-To: <585082@nixpkgs.nixlore.dev>
References: <585082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585082/commits/609af70018b053fd78d756c6a0fe0ad363e9e41d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslurm/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index cb46aec31ca2..ab80ad49697c 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -7,16 +7,18 @@
   slurm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pyslurm";
-  version = "25.11.2";
+  version = "25.11.2-unstable-2026-11-02";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "pyslurm";
     owner = "PySlurm";
-    tag = "v${version}";
-    hash = "sha256-hPAX2udntxpjibUK//Ec06EKNgUFU5AiBN15IZvgo3Q=";
+    #tag = "v${version}";
+    # https://github.com/PySlurm/pyslurm/pull/427
+    rev = "9d9a80365d158021d4dc87cbdc4ead7ecfbbec55";
+    hash = "sha256-zHPO/WqnqUA8iBc+J+uJxf+wzpDKzHf8AEd+9jiXS74=";
   };
 
   nativeBuildInputs = [ setuptools ];
