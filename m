From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sambamba: fix build
Date: Mon, 04 May 2026 14:40:48 +0000
Message-ID: <516532.patch.5d9ad169c3cd@nixpkgs.nixlore.dev>
In-Reply-To: <516532@nixpkgs.nixlore.dev>
References: <516532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516532/commits/5d9ad169c3cd028376e2dde13fd73c0514512c60
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sambamba/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sa/sambamba/package.nix b/pkgs/by-name/sa/sambamba/package.nix
index 4645d99b16af..3aa9d9cfc6b0 100644
--- a/pkgs/by-name/sa/sambamba/package.nix
+++ b/pkgs/by-name/sa/sambamba/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python3,
   which,
   ldc,
@@ -31,6 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
   ];
 
+  patches = [
+    # remove on next release; add missing break
+    (fetchpatch {
+      url = "https://github.com/biod/sambamba/commit/5fdcf6f3015cb17b805514397223f7513bc92613.patch";
+      hash = "sha256-9iJmR9rJgGKH1kSFTnUCqZ4IU+Xz923SIloeBiYmIk4=";
+    })
+  ];
+
   buildFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
