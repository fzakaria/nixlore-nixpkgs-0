From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdrtools: fix build with gcc 15
Date: Fri, 26 Dec 2025 06:49:32 +0000
Message-ID: <474256.patch.27d436e1122d@nixpkgs.nixlore.dev>
In-Reply-To: <474256@nixpkgs.nixlore.dev>
References: <474256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474256/commits/27d436e1122d3736defde8ad2f4f2d03f255e463
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrtools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cd/cdrtools/package.nix b/pkgs/by-name/cd/cdrtools/package.nix
index bf36cda6f08b..ed58c6e850cb 100644
--- a/pkgs/by-name/cd/cdrtools/package.nix
+++ b/pkgs/by-name/cd/cdrtools/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       "-Wno-error=implicit-int"
       "-Wno-error=implicit-function-declaration"
+      "-std=gnu89" # Isn't compatible with C23
     ]
     # https://github.com/macports/macports-ports/commit/656932616eebe60f4e8cfd96d8268801dad8224d
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
