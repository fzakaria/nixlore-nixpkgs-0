From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wol: fix clang build with gnu17 flag
Date: Fri, 03 Jul 2026 22:24:36 +0000
Message-ID: <538255.patch.517835d82d1a@nixpkgs.nixlore.dev>
In-Reply-To: <538255@nixpkgs.nixlore.dev>
References: <538255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538255/commits/517835d82d1a6a7a4cb0970e915caaa6222267e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
(cherry picked from commit 509a095d5fc707730cd25cea36fbadb8712da488)
---
 pkgs/by-name/wo/wol/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
index f1fc0f08c67d..ba903ed75cdf 100644
--- a/pkgs/by-name/wo/wol/package.nix
+++ b/pkgs/by-name/wo/wol/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./macos-10_7-getline.patch
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # wol's bundled gettext sources do not compile as gnu23 with clang.
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   nativeBuildInputs = [
     perl # for pod2man in order to get a manpage
     autoreconfHook # for the patch
