From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tree-sitter: add lld to runtime PATH
Date: Tue, 19 May 2026 14:38:27 +0000
Message-ID: <521961.patch.42fbeb4852dd@nixpkgs.nixlore.dev>
In-Reply-To: <521961@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961/commits/42fbeb4852dd85229acc92998cf61ad81c69476c
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tree-sitter invokes lld when linking parsers at runtime, so it must be
available on PATH for the wrapped binary.

Assisted-By: Claude Opus 4.7 (1M context)
---
 pkgs/by-name/tr/tree-sitter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 70579e4192d1..1a53eec0d5a6 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -20,6 +20,7 @@
   buildPackages,
   pkgsCross,
   makeBinaryWrapper,
+  lld,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   webUISupport ? false,
@@ -199,7 +200,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/tree-sitter \
-      --set-default TREE_SITTER_WASI_SDK_PATH ${pkgsCross.wasi32.stdenv.cc}
+      --set-default TREE_SITTER_WASI_SDK_PATH ${pkgsCross.wasi32.stdenv.cc} \
+      --prefix PATH : ${lib.makeBinPath [ lld ]}
   '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
