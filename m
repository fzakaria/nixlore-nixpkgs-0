From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: fix build with GCC 16
Date: Tue, 20 Oct 2026 21:05:14 +0000
Message-ID: <576551.patch.58b50e570e59@nixpkgs.nixlore.dev>
In-Reply-To: <576551@nixpkgs.nixlore.dev>
References: <576551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576551/commits/58b50e570e59b8f1633db48af1aaad0a12cbf1cf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 reports false -Warray-bounds positives in std::sort (used in
DynamicWorld::soundOclusion, which bounds-checks before sorting) and
std::vector::resize, and upstream builds with -Werror. Demote them to
warnings, the workaround from the upstream issue.

GCC bug: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124945
Upstream issue: https://github.com/Try/OpenGothic/issues/1010

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/opengothic/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index cdf70ae31af8..f1d04fb63daf 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-validation-layers
   ];
 
+  # GCC 16 false positive in std::sort/std::vector::resize (https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124945),
+  # turned fatal by upstream's -Werror: https://github.com/Try/OpenGothic/issues/1010
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds";
+
   installPhase = ''
     runHook preInstall
 
