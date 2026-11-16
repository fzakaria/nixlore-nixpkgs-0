From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgadmin4: raise node heap for webpack
Date: Mon, 16 Nov 2026 17:18:20 +0000
Message-ID: <589098.patch.c92904b8da46@nixpkgs.nixlore.dev>
In-Reply-To: <589098@nixpkgs.nixlore.dev>
References: <589098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589098/commits/c92904b8da469659026bffa26e53e7da407f098d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pg/pgadmin4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 6fb1a953fcd7..d020f47d4301 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -55,6 +55,7 @@ pythonPackages.buildPythonApplication rec {
 
   # from Dockerfile
   env.CPPFLAGS = "-DPNG_ARM_NEON_OPT=0";
+  env.NODE_OPTIONS = "--max-old-space-size=3072";
 
   format = "setuptools";
 
