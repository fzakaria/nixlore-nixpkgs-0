From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ispell: fix build with gcc 15
Date: Fri, 26 Dec 2025 06:59:00 +0000
Message-ID: <474258.patch.7c25efb42c7b@nixpkgs.nixlore.dev>
In-Reply-To: <474258@nixpkgs.nixlore.dev>
References: <474258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474258/commits/7c25efb42c7b4b33c89b2ce592a5a42cce2437de
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/is/ispell/package.nix b/pkgs/by-name/is/ispell/package.nix
index e7b97ffe11c0..08d17d88fd61 100644
--- a/pkgs/by-name/is/ispell/package.nix
+++ b/pkgs/by-name/is/ispell/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     EOF
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17"; # Doesn't compile with C23
+
   meta = {
     description = "Interactive spell-checking program for Unix";
     homepage = "https://www.cs.hmc.edu/~geoff/ispell.html";
