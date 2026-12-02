From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deno: update the rustyv8 build for Cargo 1.100 build-dir v2 changes
Date: Wed, 02 Dec 2026 03:58:23 +0000
Message-ID: <596408.patch.580d9756be31@nixpkgs.nixlore.dev>
In-Reply-To: <596408@nixpkgs.nixlore.dev>
References: <596408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596408/commits/580d9756be316f727f0bedc1d80529d5850c73e3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, there is not currently a supported way to get artifacts
from the build directories. The only thing we can do is update the
build’s install phase to get them from the new location.

See:
- https://blog.rust-lang.org/2026/03/13/call-for-testing-build-dir-layout-v2/
- https://github.com/rust-lang/cargo/issues/13663
---
 pkgs/by-name/de/deno/rusty-v8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index e566554f68fe..3395a19665b6 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -172,9 +172,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    cp target/*/release/gn_out/obj/librusty_v8${stdenv.hostPlatform.extensions.staticLibrary} $out
+    cp target/*/release/build/gn_out/obj/librusty_v8${stdenv.hostPlatform.extensions.staticLibrary} $out
     # workaround for riscv64 because has no pre-generated bindings.
-    cp target/*/release/gn_out/src_binding.rs $binding
+    cp target/*/release/build/gn_out/src_binding.rs $binding
 
     runHook postInstall
   '';
