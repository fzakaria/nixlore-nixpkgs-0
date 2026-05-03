From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] deno: Disable _FORTIFY_SOURCE=3 on rusty-v8
Date: Sun, 03 May 2026 20:55:38 +0000
Message-ID: <516229.patch.40712b38c53e@nixpkgs.nixlore.dev>
In-Reply-To: <516229@nixpkgs.nixlore.dev>
References: <516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516229/commits/40712b38c53ea198038220928a3699cd3fecc798
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Arch Linux, fortification level 3 is incompatible with some
used functionality. Irrespective of that, the v8 build sets this as
well, although on level 2 in our case.
---
 pkgs/by-name/de/deno/rusty-v8/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index b781960359c1..725ecebed0b3 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -144,9 +144,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "simdutf" ];
 
-  # rusty-v8 has its own default hardening flags, which are "extensive" for release builds as long as `use_custom_libcxx` stays true.
-  # Avoids many warnings about redefined macros (on build failures) and uses the upstream flag.
-  hardeningDisable = [ "libcxxhardeningfast" ];
+  hardeningDisable = [
+    # rusty-v8 has its own default hardening flags, which are "extensive" for release builds as long as `use_custom_libcxx` stays true.
+    # Avoids many warnings about redefined macros (on build failures) and uses the upstream flag.
+    "libcxxhardeningfast"
+    # from Arch Linux: this uses malloc_usable_size, which is incompatible with fortification level 3
+    # https://gitlab.archlinux.org/archlinux/packaging/packages/deno/-/blob/cd9bdf9e67381da413142413646bd8648807510a/PKGBUILD#L49
+    "fortify3"
+  ];
 
   checkFlags = [
     # These tests probably fail due to a more recent rustc version (upstream: 1.89.0, here: 1.93.0)
