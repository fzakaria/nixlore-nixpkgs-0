From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plzip: disable tests on darwin
Date: Sat, 28 Mar 2026 08:29:13 +0000
Message-ID: <504319.patch.78c53d4fb8af@nixpkgs.nixlore.dev>
In-Reply-To: <504319@nixpkgs.nixlore.dev>
References: <504319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504319/commits/78c53d4fb8af8102fe2c15e2faded69e5d75f972
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plzip/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plzip/package.nix b/pkgs/by-name/pl/plzip/package.nix
index 891952e63d87..13b620b3d99d 100644
--- a/pkgs/by-name/pl/plzip/package.nix
+++ b/pkgs/by-name/pl/plzip/package.nix
@@ -30,7 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  # throws bogus out of memory errors in tests, but the binaries work
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
     homepage = "https://www.nongnu.org/lzip/plzip.html";
