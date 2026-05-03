From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] deno: Stop setting `_LIBCPP_HARDENING_MODE` on rusty-v8
Date: Sun, 03 May 2026 20:55:37 +0000
Message-ID: <516229.patch.0058564cb50b@nixpkgs.nixlore.dev>
In-Reply-To: <516229@nixpkgs.nixlore.dev>
References: <516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516229/commits/0058564cb50b6e9403793d38df7bc3b8a850f5ef
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And rely on the upstream project.
---
 pkgs/by-name/de/deno/rusty-v8/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index c93f2117b36b..b781960359c1 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -144,6 +144,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "simdutf" ];
 
+  # rusty-v8 has its own default hardening flags, which are "extensive" for release builds as long as `use_custom_libcxx` stays true.
+  # Avoids many warnings about redefined macros (on build failures) and uses the upstream flag.
+  hardeningDisable = [ "libcxxhardeningfast" ];
+
   checkFlags = [
     # These tests probably fail due to a more recent rustc version (upstream: 1.89.0, here: 1.93.0)
     "--skip=ui"
