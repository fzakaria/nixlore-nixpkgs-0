From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regclient: fix build
Date: Sat, 03 Oct 2026 07:15:52 +0000
Message-ID: <569689.patch.7007c751a2ae@nixpkgs.nixlore.dev>
In-Reply-To: <569689@nixpkgs.nixlore.dev>
References: <569689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569689/commits/7007c751a2ae9bfb522d01122375faa4f3292f42
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying outputBin outside the scope of postInstall causes issues in subsequent phases.
---
 pkgs/by-name/re/regclient/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
index cf0e04d4f834..6a3603abe6e8 100644
--- a/pkgs/by-name/re/regclient/package.nix
+++ b/pkgs/by-name/re/regclient/package.nix
@@ -47,8 +47,8 @@ buildGoModule (finalAttrs: {
   postInstall = lib.concatMapStringsSep "\n" (
     bin:
     ''
-      export bin=''$${bin}
-      export outputBin=bin
+      local bin=''$${bin}
+      local outputBin=bin
 
       mkdir -p $bin/bin
       mv $out/bin/${bin} $bin/bin
@@ -61,8 +61,6 @@ buildGoModule (finalAttrs: {
     ''
     + ''
       lndir -silent $bin $out
-
-      unset bin outputBin
     ''
   ) bins;
 
