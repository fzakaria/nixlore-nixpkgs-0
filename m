From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] casadi: use python.libPrefix
Date: Sat, 17 Oct 2026 01:47:15 +0000
Message-ID: <575076.patch.c62d95be8944@nixpkgs.nixlore.dev>
In-Reply-To: <575076@nixpkgs.nixlore.dev>
References: <575076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575076/commits/c62d95be8944d48f4f4a16f518b4cc9054bbb6f2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casadi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index af7000634a18..c4dc88d6d457 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       "add_library(_casadi MODULE \''${PYTHON_FILE})" \
       "add_library(_casadi MODULE \''${PYTHON_FILE})
        target_include_directories(_casadi SYSTEM PRIVATE
-         ${python3Packages.python}/include/python3.${python3Packages.python.sourceVersion.minor})"
+         ${python3Packages.python}/include/${python3Packages.python.libPrefix})"
 
     # I have no clue. without this, it tries to install a non existent file.
     # maybe a run without SWIG_IMPORT is required before a run with SWIG_IMPORT.
