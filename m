From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pfsshell: mark broken due to fuse2 removal
Date: Sun, 25 Oct 2026 14:53:24 +0000
Message-ID: <578828.patch.fbfdb90dd9bf@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/fbfdb90dd9bf48d30c10630bf84dc92964a1fcb6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfsshell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pf/pfsshell/package.nix b/pkgs/by-name/pf/pfsshell/package.nix
index b1356ef647af..f21153e62c8e 100644
--- a/pkgs/by-name/pf/pfsshell/package.nix
+++ b/pkgs/by-name/pf/pfsshell/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [ (lib.mesonBool "enable_pfsfuse" true) ];
 
   meta = {
+    broken = true; # stuck on fuse2
     inherit (finalAttrs.src.meta) homepage;
     description = "PFS (PlayStation File System) shell for POSIX-based systems";
     platforms = lib.platforms.unix;
