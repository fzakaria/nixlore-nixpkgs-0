From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.pyspx: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:06 +0000
Message-ID: <532778.patch.fb290d5d24ff@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/fb290d5d24ff35af71102ad0bd878d908c2977b5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyspx/default.nix b/pkgs/development/python-modules/pyspx/default.nix
index 07e9db803be8..94b8a5a9bf79 100644
--- a/pkgs/development/python-modules/pyspx/default.nix
+++ b/pkgs/development/python-modules/pyspx/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="0.5.0"' 'version="${version}"'
+  '';
+
   build-system = [
     cffi
     setuptools
