From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: fix aarch64-linux build with GCC 16
Date: Wed, 18 Nov 2026 13:50:26 +0000
Message-ID: <589923.patch.9738598bb6f8@nixpkgs.nixlore.dev>
In-Reply-To: <589923@nixpkgs.nixlore.dev>
References: <589923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589923/commits/9738598bb6f807adfcba6fed5b10039fc3aa9366
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opengothic/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index f1d04fb63daf..e8c6f5f6a700 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -43,9 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-validation-layers
   ];
 
-  # GCC 16 false positive in std::sort/std::vector::resize (https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124945),
-  # turned fatal by upstream's -Werror: https://github.com/Try/OpenGothic/issues/1010
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds";
+  # GCC 16 false positives turned fatal by upstream's -Werror: https://github.com/Try/OpenGothic/issues/1010
+  # array-bounds in std::sort/std::vector::resize (https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124945),
+  # stringop-overflow in the bounds-checked string_frm::implWrite (aarch64 only)
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds -Wno-error=stringop-overflow";
 
   installPhase = ''
     runHook preInstall
