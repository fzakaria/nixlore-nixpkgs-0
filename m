From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipe: fix build with GCC 16
Date: Wed, 07 Oct 2026 15:17:59 +0000
Message-ID: <571362.patch.ba627c5bdc65@nixpkgs.nixlore.dev>
In-Reply-To: <571362@nixpkgs.nixlore.dev>
References: <571362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571362/commits/ba627c5bdc651b81e11a5246e76ee2aa65a81d65
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipebase.h uses uint16_t and uint8_t without including a header that
declares them. GCC 16's libstdc++ no longer provides them transitively,
so the build fails in every file including ipebase.h.

Upstream fixed this by including <stdint.h>, but that commit does not
apply to 7.2.30 because the include list was reordered since. Fetch
Debian's backport of the same one-line change instead.

https://github.com/otfried/ipe/commit/7fd48c1b27a5bdaf773e12fe39ae444467007342
https://salsa.debian.org/science-team/ipe/-/commit/e6dc9db1e2d889e86bfa21a95775e778f82ae802

Built on x86_64-linux with GCC 16.2.0; ipescript runs a Lua probe that
uses the ipe bindings.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ip/ipe/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ip/ipe/package.nix b/pkgs/by-name/ip/ipe/package.nix
index 48e6dfc8decc..95e16bb49303 100644
--- a/pkgs/by-name/ip/ipe/package.nix
+++ b/pkgs/by-name/ip/ipe/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   makeDesktopItem,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   copyDesktopItems,
   cairo,
@@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bvwEgEP/cinigixJr8e964sm6secSK+7Ul7WFfwM0gE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-gcc16-missing-include.patch";
+      url = "https://salsa.debian.org/science-team/ipe/-/raw/e6dc9db1e2d889e86bfa21a95775e778f82ae802/debian/patches/0002-include-stding.patch";
+      hash = "sha256-E5F7+qL0ZFTkfixO2+yIhNvKZKW0kltkHDfN+EcB/w8=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
