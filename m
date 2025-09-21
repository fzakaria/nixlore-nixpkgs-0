From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] c-blosc: backport patch for cmake 4 compatibility
Date: Sun, 21 Sep 2025 16:22:18 +0000
Message-ID: <445006.patch.d94376d87f0f@nixpkgs.nixlore.dev>
In-Reply-To: <445006@nixpkgs.nixlore.dev>
References: <445006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445006/commits/d94376d87f0fa85c2aeb7483d2521bcce824ce86
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/c-blosc/1.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/c-blosc/1.nix b/pkgs/development/libraries/c-blosc/1.nix
index 169f27b0f937..a1443571ce5e 100644
--- a/pkgs/development/libraries/c-blosc/1.nix
+++ b/pkgs/development/libraries/c-blosc/1.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   testers,
 
@@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-YelKkEXAh27J0Mq1BExGuKNCYBgJCc3nwmmWLr4ZfVI=";
   };
 
+  patches = [
+    # backport patch for cmake 4 compatibility
+    (fetchpatch {
+      url = "https://github.com/Blosc/c-blosc/commit/051b9d2cb9437e375dead8574f66d80ebce47bee.patch";
+      hash = "sha256-90dUd8KQqq+uVbngfoKF45rmFxbLVVgZjg0Xfc/vpcc=";
+    })
+  ];
+
   # https://github.com/NixOS/nixpkgs/issues/144170
   postPatch = ''
     sed -i -E \
