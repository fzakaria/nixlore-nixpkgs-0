From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wasmedge: 0.16.3 -> 0.17.1
Date: Mon, 24 Aug 2026 19:22:06 +0000
Message-ID: <556171.patch.1245aec8821e@nixpkgs.nixlore.dev>
In-Reply-To: <556171@nixpkgs.nixlore.dev>
References: <556171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556171/commits/1245aec8821e8c0df891261265f13cda6cba005c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmedge/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasmedge/package.nix b/pkgs/by-name/wa/wasmedge/package.nix
index 984bb3fd6d28..07af099d8049 100644
--- a/pkgs/by-name/wa/wasmedge/package.nix
+++ b/pkgs/by-name/wa/wasmedge/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   llvmPackages_19,
   boost,
   cmake,
@@ -24,15 +25,27 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wasmedge";
-  version = "0.16.3";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "WasmEdge";
     repo = "WasmEdge";
     rev = finalAttrs.version;
-    sha256 = "sha256-Z6SnTKLW1nBa9gCSDO3d+CmwfWpGRAb2D9ZCoqqqMjk=";
+    hash = "sha256-+Z9mhIoRc8iJoCPafbkX3lB9nQAysKB5gjLmq8AUk/I=";
   };
 
+  patches = [
+    # fmt 12.2's uint128 fallback does not support unary complement. PR #4936
+    # was merged into WasmEdge's main development history on June 5, but the
+    # 0.17.1 release was cut from a separate release line that diverged from
+    # that history on May 18. The fix was not cherry-picked into that release
+    # line.
+    (fetchpatch {
+      url = "https://github.com/WasmEdge/WasmEdge/commit/41a01b6b4f40defbac0dd551663c542cdcf9ae76.patch";
+      hash = "sha256-g8EOz/dldPN7oM9+IKfwGCqMQgD8FnsT2w2WsyLdR60=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     llvmPackages.lld
