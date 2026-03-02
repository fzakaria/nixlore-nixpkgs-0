From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] TODO: squash this into previous commit after review
Date: Mon, 02 Mar 2026 23:39:57 +0000
Message-ID: <496013.patch.d9b2d9b8aafe@nixpkgs.nixlore.dev>
In-Reply-To: <496013@nixpkgs.nixlore.dev>
References: <496013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496013/commits/d9b2d9b8aafe6c943c3eacb4217d1e0a0d4fcfa8
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename `run.py` to `pname` such that after installation as package
execution from CLI matches package name
---
 pkgs/by-name/de/deep-live-cam/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deep-live-cam/package.nix b/pkgs/by-name/de/deep-live-cam/package.nix
index b43425f8a0a6..95c5b4cfb5e2 100644
--- a/pkgs/by-name/de/deep-live-cam/package.nix
+++ b/pkgs/by-name/de/deep-live-cam/package.nix
@@ -156,6 +156,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
     mkdir ./src;
     touch ./src/__init__.py;
     mv run.py tkinter_fix.py modules ./src/;
+    mv ./src/{run.py,${finalAttrs.pname}}
 
     tee setup.py <<'EOF'
     from setuptools import setup
@@ -169,7 +170,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
         author='${finalAttrs.src.owner}',
         description='${finalAttrs.meta.description}',
         install_requires=install_requires,
-        scripts=[ 'src/run.py' ],
+        scripts=[ 'src/${finalAttrs.pname}' ],
     )
     EOF
   '';
