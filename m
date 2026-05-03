From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] arachne-pnr: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:56 +0000
Message-ID: <516135.patch.43b6fbb9ee28@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/43b6fbb9ee2818bae1ecd8bfaae7cff25ca1bddd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arachne-pnr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arachne-pnr/package.nix b/pkgs/by-name/ar/arachne-pnr/package.nix
index 6b3b29170e6b..0bc50bd2d685 100644
--- a/pkgs/by-name/ar/arachne-pnr/package.nix
+++ b/pkgs/by-name/ar/arachne-pnr/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace ./Makefile \
-      --replace 'echo UNKNOWN' 'echo ${lib.substring 0 10 src.rev}'
+      --replace-fail 'echo UNKNOWN' 'echo ${lib.substring 0 10 src.rev}'
   '';
 
   meta = {
