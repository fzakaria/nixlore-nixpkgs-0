From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ! nixfmt
Date: Thu, 17 Jul 2025 19:30:29 +0000
Message-ID: <426188.patch.6b85409695b1@nixpkgs.nixlore.dev>
In-Reply-To: <426188@nixpkgs.nixlore.dev>
References: <426188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426188/commits/6b85409695b1a0252d3f6fd5c51f5d232751b2ea
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 3c901a2e65de..3e255bb7547f 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -37,11 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMANIFOLD_PAR=TBB"
   ];
 
-  excludedTestPatterns =
-    lib.optionals stdenv.isDarwin [
-      # https://github.com/elalish/manifold/issues/1306
-      "Manifold.Simplify"
-    ];
+  excludedTestPatterns = lib.optionals stdenv.isDarwin [
+    # https://github.com/elalish/manifold/issues/1306
+    "Manifold.Simplify"
+  ];
   doCheck = true;
   checkPhase = ''
     test/manifold_test --gtest_filter=-${builtins.concatStringsSep ":" finalAttrs.excludedTestPatterns}
