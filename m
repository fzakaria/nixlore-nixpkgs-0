From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: use system libgit2 and sqlite
Date: Thu, 29 Oct 2026 15:31:00 +0000
Message-ID: <580557.patch.de6da0d19316@nixpkgs.nixlore.dev>
In-Reply-To: <580557@nixpkgs.nixlore.dev>
References: <580557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580557/commits/de6da0d193169ac8497420f17a6d18912849c7e8
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 9e427b6d32d4..79aeaa9b0c92 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -11,6 +11,7 @@
   libx11,
   nghttp2,
   libgit2,
+  sqlite,
   withDefaultFeatures ? true,
   additionalFeatures ? (p: p),
   nix-update-script,
@@ -55,13 +56,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     zstd
+    libgit2
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ zlib ]
   ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isLinux) [ libx11 ]
-  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isDarwin) [
-    nghttp2
-    libgit2
-  ];
+  ++ lib.optionals (withDefaultFeatures && stdenv.hostPlatform.isDarwin) [ nghttp2 ];
 
   buildNoDefaultFeatures = !withDefaultFeatures;
   buildFeatures = additionalFeatures [ ];
