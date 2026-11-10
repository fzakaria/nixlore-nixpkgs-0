From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-stack: fix build with system libgit2
Date: Tue, 10 Nov 2026 01:37:11 +0000
Message-ID: <585838.patch.5235b6e4b04e@nixpkgs.nixlore.dev>
In-Reply-To: <585838@nixpkgs.nixlore.dev>
References: <585838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585838/commits/5235b6e4b04e1084bea815905116f8956a68b42a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-stack/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-stack/package.nix b/pkgs/by-name/gi/git-stack/package.nix
index 6c88f135ea9f..d45a2f27a867 100644
--- a/pkgs/by-name/gi/git-stack/package.nix
+++ b/pkgs/by-name/gi/git-stack/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   testers,
   git-stack,
+  libgit2,
+  pkg-config,
   stdenv,
   zlib,
 }:
@@ -20,11 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-n+kU6OLwsAjUVc1LPZpcn54FJroU09LNWmrar2oNyXI=";
 
-  buildInputs =
-    [ ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      zlib
-    ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libgit2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    zlib
+  ];
 
   # Many tests try to access the file system.
   doCheck = false;
