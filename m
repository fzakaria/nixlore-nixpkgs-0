From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lapack-reference: add missing pkgConfigModules
Date: Tue, 24 Nov 2026 14:32:01 +0000
Message-ID: <592591.patch.2537e325b9c3@nixpkgs.nixlore.dev>
In-Reply-To: <592591@nixpkgs.nixlore.dev>
References: <592591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592591/commits/2537e325b9c35824d447310519db8c1d633c6a16
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack-reference/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index 7dd3be0fb803..393f0549be65 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -94,7 +94,12 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.netlib.org/lapack/";
     maintainers = with lib.maintainers; [ markuskowa ];
     license = lib.licenses.bsd3;
-    pkgConfigModules = [ "lapack" ];
+    pkgConfigModules = [
+      "blas"
+      "cblas"
+      "lapack"
+      "lapacke"
+    ];
     platforms = lib.platforms.all;
   };
 })
