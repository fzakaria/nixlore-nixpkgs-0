From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1: use fetchpatch instead of fetchpatch2 for reproducibility
Date: Wed, 27 Aug 2025 15:01:10 +0000
Message-ID: <437544.patch.4fe0fdc6be6a@nixpkgs.nixlore.dev>
In-Reply-To: <437544@nixpkgs.nixlore.dev>
References: <437544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437544/commits/4fe0fdc6be6a51e185497bac7536000016ea910f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 71d65c1d9311..20ade7cd9e6d 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch2,
+  fetchpatch,
   gitUpdater,
   cmake,
   nasm,
@@ -24,9 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (fetchpatch2 {
-      url = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1";
-      hash = "sha256-QVdvqWWT5tlNKBX9pQJwWgaOq+wNkYiBJTSeytRxrwo=";
+    (fetchpatch {
+      url = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch";
+      hash = "sha256-hcSSkeRwjNvi3fELZIJwC6qQv0wNTfnfiOOUsH0IBUw=";
     })
   ];
 
