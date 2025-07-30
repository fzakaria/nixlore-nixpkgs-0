From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: add freebsd to binary bootstrap platforms
Date: Wed, 30 Jul 2025 06:47:11 +0000
Message-ID: <429540.patch.317a31d10d5c@nixpkgs.nixlore.dev>
In-Reply-To: <429540@nixpkgs.nixlore.dev>
References: <429540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429540/commits/317a31d10d5cdd6c781274b26444834872969fa4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from 8a6b6167bbf6178f9ff150025a4f06a48b02f039
---
 pkgs/development/compilers/go/binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index 46f649930455..30c71f0b48ef 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     homepage = "https://go.dev/";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.golang ];
-    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    platforms = lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.linux;
     badPlatforms = [
       # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
       # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
