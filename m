From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pgadmin4: raise node heap for webpack
Date: Tue, 17 Nov 2026 14:06:54 +0000
Message-ID: <589528.patch.523e35afc52d@nixpkgs.nixlore.dev>
In-Reply-To: <589528@nixpkgs.nixlore.dev>
References: <589528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589528/commits/523e35afc52def8f573280f456a90e9d69e93e97
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit c92904b8da469659026bffa26e53e7da407f098d)
---
 pkgs/by-name/pg/pgadmin4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 751df1ae6606..c9530c10a61e 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -60,6 +60,7 @@ pythonPackages.buildPythonApplication rec {
 
   # from Dockerfile
   env.CPPFLAGS = "-DPNG_ARM_NEON_OPT=0";
+  env.NODE_OPTIONS = "--max-old-space-size=3072";
 
   format = "setuptools";
 
