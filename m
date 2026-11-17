From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslurm: 25.11.2-unstable-2026-11-02 -> 26.05.0
Date: Tue, 17 Nov 2026 10:18:57 +0000
Message-ID: <589443.patch.cb5eede1aa21@nixpkgs.nixlore.dev>
In-Reply-To: <589443@nixpkgs.nixlore.dev>
References: <589443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589443/commits/cb5eede1aa218edc06aec62e4f7519e5bc44e3cc
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslurm/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index da6eb2d5e98a..166324f5e57c 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -7,18 +7,16 @@
   slurm,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pyslurm";
-  version = "25.11.2-unstable-2026-11-02";
+  version = "26.05.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "pyslurm";
     owner = "PySlurm";
-    #tag = "v${version}";
-    # https://github.com/PySlurm/pyslurm/pull/427
-    rev = "9d9a80365d158021d4dc87cbdc4ead7ecfbbec55";
-    hash = "sha256-zHPO/WqnqUA8iBc+J+uJxf+wzpDKzHf8AEd+9jiXS74=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0RiQrK+NO85MyF7nCsSMbAnbHFl7Zi+hqNrdGYDyaLw=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -42,4 +40,4 @@ buildPythonPackage {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
   };
-}
+})
