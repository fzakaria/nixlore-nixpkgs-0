From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmedge: 0.17.1 -> 0.18.1
Date: Wed, 02 Dec 2026 12:29:36 +0000
Message-ID: <596582.patch.ddf22e2b6b68@nixpkgs.nixlore.dev>
In-Reply-To: <596582@nixpkgs.nixlore.dev>
References: <596582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596582/commits/ddf22e2b6b680aa4a466686a8bf80990e004ff53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmedge/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wa/wasmedge/package.nix b/pkgs/by-name/wa/wasmedge/package.nix
index a551ddfb7e55..d98e26270ef4 100644
--- a/pkgs/by-name/wa/wasmedge/package.nix
+++ b/pkgs/by-name/wa/wasmedge/package.nix
@@ -17,28 +17,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wasmedge";
-  version = "0.17.1";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "WasmEdge";
     repo = "WasmEdge";
     tag = finalAttrs.version;
-    hash = "sha256-+Z9mhIoRc8iJoCPafbkX3lB9nQAysKB5gjLmq8AUk/I=";
+    hash = "sha256-tunENVndk+bhZ55hiRUSdm8EXljJMuKY0VBZ+EGYB9M=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
   patches = [
-    # fmt 12.2's uint128 fallback does not support unary complement. PR #4936
-    # was merged into WasmEdge's main development history on June 5, but the
-    # 0.17.1 release was cut from a separate release line that diverged from
-    # that history on May 18. The fix was not cherry-picked into that release
-    # line.
-    (fetchpatch {
-      url = "https://github.com/WasmEdge/WasmEdge/commit/41a01b6b4f40defbac0dd551663c542cdcf9ae76.patch";
-      hash = "sha256-g8EOz/dldPN7oM9+IKfwGCqMQgD8FnsT2w2WsyLdR60=";
-    })
   ];
 
   nativeBuildInputs = [
