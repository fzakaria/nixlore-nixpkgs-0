From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conduit: use lib.cmakeFeature for CMAKE_SYSTEM_VERSION
Date: Fri, 10 Oct 2025 23:38:51 +0000
Message-ID: <450843.patch.0ea3da2861cf@nixpkgs.nixlore.dev>
In-Reply-To: <450843@nixpkgs.nixlore.dev>
References: <450843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450843/commits/0ea3da2861cf60cd7ba1ae9cfd26ce968e121c8a
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use lib.cmakeFeature instead of plain string for consistency with other cmake flags.
---
 pkgs/by-name/co/conduit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
index e5172dd05976..b86b3f91bfac 100644
--- a/pkgs/by-name/co/conduit/package.nix
+++ b/pkgs/by-name/co/conduit/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     # Don't leak kernel version into the build output for reproducibility
-    "-DCMAKE_SYSTEM_VERSION="
+    (lib.cmakeFeature "CMAKE_SYSTEM_VERSION" "")
     (lib.cmakeBool "ENABLE_MPI" mpiSupport)
   ];
 
