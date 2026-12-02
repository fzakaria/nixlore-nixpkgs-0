From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deno: avoid installing debug symbols on Darwin
Date: Wed, 02 Dec 2026 03:58:24 +0000
Message-ID: <596408.patch.c7ef884a9e01@nixpkgs.nixlore.dev>
In-Reply-To: <596408@nixpkgs.nixlore.dev>
References: <596408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596408/commits/c7ef884a9e016d10aac178b963611418f58d7e99
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index be43e8092833..29151de495f5 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -247,6 +247,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       -name "libtest_ffi${stdenv.hostPlatform.extensions.sharedLibrary}" -o \
       -name "libtest_napi${stdenv.hostPlatform.extensions.sharedLibrary}" \) \
       -delete
+  ''
+  # Manually debug symbols. They break postInstall, which expects to delete anything other than `deno` in $out/bin.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm -rf target/aarch64-apple-darwin/release/deno.dSYM
   '';
 
   postInstall = ''
