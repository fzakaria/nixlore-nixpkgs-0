From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache.links: pass through C++ language support
Date: Fri, 17 Jul 2026 14:54:34 +0000
Message-ID: <542972.patch.13e0f1437f9a@nixpkgs.nixlore.dev>
In-Reply-To: <542972@nixpkgs.nixlore.dev>
References: <542972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542972/commits/13e0f1437f9ae0f9b56c0beada20db1c66dd2f8b
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc-wrapper uses langCC to add the C++ standard library include paths when wrapping Clang. ccache.links dropped this marker, leaving ccacheStdenv with clangStdenv unable to find standard C++ headers.

Pass the marker through from the wrapped compiler.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/cc/ccache/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index c836ea06440d..98b457b90045 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
           isClang = unwrappedCC.isClang or false;
           isGNU = unwrappedCC.isGNU or false;
           isCcache = true;
+          langCC = unwrappedCC.langCC or false;
         }
         // builtins.intersectAttrs {
           hardeningUnsupportedFlagsByTargetPlatform = null;
