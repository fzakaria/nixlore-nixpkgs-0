From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.systems: build MinGW with the split GCC package set
Date: Wed, 14 Oct 2026 12:22:35 +0000
Message-ID: <573992.patch.396815491714@nixpkgs.nixlore.dev>
In-Reply-To: <573992@nixpkgs.nixlore.dev>
References: <573992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573992/commits/396815491714ca97e32361105532f163df75a183
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gccNGPackages` already builds MinGW's threading library, `mcfgthreads`,
and gives `libgcc` the `mcf` threading model there, as the monolithic
`gcc` does via `threadsCross`. Switch MinGW over.

Only off aarch64, where Windows already uses LLVM.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 lib/systems/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index c23cf55ecfae..74fbea534b7e 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -162,10 +162,16 @@ let
 
         # Use the split GCC package set (`gccNGPackages`) instead of the
         # monolithic `gcc`.
-        #
-        # NetBSD is here to dogfood it: it is low tier and has to use GCC
-        # rather than LLVM.
-        useGccNG = final.isCygwin || final.isNetBSD;
+        useGccNG =
+
+          # Cygwin and NetBSD are natural candidates to dogfood it: they are low
+          # tier and have to use GCC rather than LLVM.
+          final.isCygwin
+          || final.isNetBSD
+
+          # MinGW is a higher profile but still lower tier test. It only uses
+          # it off aarch64 since it uses LLVM there already.
+          || (final.isMinGW && !final.isAarch64);
 
         libc =
           if final.isDarwin then
