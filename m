From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bup: remove optional python-fuse dependency
Date: Fri, 29 May 2026 23:59:08 +0000
Message-ID: <525781.patch.e60690aed81b@nixpkgs.nixlore.dev>
In-Reply-To: <525781@nixpkgs.nixlore.dev>
References: <525781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525781/commits/e60690aed81bdfa87afa101a32c7e98fd4366c34
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bup fails gracefully and instructs to install the dependency, which we
won't provide because it depends on fuse2 which is being removed for
NixOS 26.11.
---
 pkgs/by-name/bu/bup/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bu/bup/package.nix b/pkgs/by-name/bu/bup/package.nix
index fa70ade74732..01e0b8d5dfeb 100644
--- a/pkgs/by-name/bu/bup/package.nix
+++ b/pkgs/by-name/bu/bup/package.nix
@@ -26,7 +26,6 @@ let
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       pyxattr
       pylibacl
-      fuse
     ];
 in
 
