From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pypy3Packages.brotlicffi: fix build
Date: Sun, 18 Jan 2026 17:53:18 +0000
Message-ID: <481375.patch.e2cbba546005@nixpkgs.nixlore.dev>
In-Reply-To: <481375@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375/commits/e2cbba546005982699939182f450fe642b77c4b7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brotlicffi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index a2aaf2b1dd3f..e7a840c43025 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -3,9 +3,11 @@
   fetchFromGitHub,
   buildPythonPackage,
   cffi,
+  isPyPy,
   # overridden as pkgs.brotli
   brotli,
   setuptools,
+  pycparser,
   pytestCheckHook,
   hypothesis,
 }:
@@ -28,7 +30,7 @@ buildPythonPackage rec {
 
   propagatedNativeBuildInputs = [ cffi ];
 
-  dependencies = [ cffi ];
+  dependencies = [ cffi ] ++ lib.optional isPyPy pycparser;
 
   preBuild = ''
     export USE_SHARED_BROTLI=1
