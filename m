From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manifold: disable Manifold.Simplify on darwin, enable CrossSection.RoundOffset everywhere
Date: Thu, 17 Jul 2025 19:30:28 +0000
Message-ID: <426188.patch.e08a79dd70d7@nixpkgs.nixlore.dev>
In-Reply-To: <426188@nixpkgs.nixlore.dev>
References: <426188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426188/commits/e08a79dd70d744c910c17bc9547d39488d8f9a94
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 55e596fee69c..3c901a2e65de 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -37,9 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMANIFOLD_PAR=TBB"
   ];
 
+  excludedTestPatterns =
+    lib.optionals stdenv.isDarwin [
+      # https://github.com/elalish/manifold/issues/1306
+      "Manifold.Simplify"
+    ];
   doCheck = true;
   checkPhase = ''
-    test/manifold_test --gtest_filter=-CrossSection.RoundOffset
+    test/manifold_test --gtest_filter=-${builtins.concatStringsSep ":" finalAttrs.excludedTestPatterns}
   '';
 
   passthru = {
