From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-lambda: zig_0_13 -> zig
Date: Thu, 20 Aug 2026 13:01:07 +0000
Message-ID: <554695.patch.63ceec08859b@nixpkgs.nixlore.dev>
In-Reply-To: <554695@nixpkgs.nixlore.dev>
References: <554695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554695/commits/63ceec08859b5e68df8a700074b28a846f474bf9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-lambda, as far as we can tell, only uses zig to call into
cargo-zigbuild. cargo-zigbuild supports the latest versions of zig, and
the main `cargo-zigbuild` derivation seems to have had a fine time with
an unpinned zig. since we aim to drop zig 0.13 soon as it depends on the
long-eol llvm 18, we unpin this to work towards that.

we do not use aws lambda, and thus cannot entirely test this, but
initing a simple test project with `cargo lambda new` and building a
project with `cargo lambda build` (which should default to using
`cargo-zigbuild` interally) appears to work fine.
---
 pkgs/by-name/ca/cargo-lambda/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-lambda/package.nix b/pkgs/by-name/ca/cargo-lambda/package.nix
index f9abd7ca8c5f..be63671d6bff 100644
--- a/pkgs/by-name/ca/cargo-lambda/package.nix
+++ b/pkgs/by-name/ca/cargo-lambda/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   openssl,
   stdenv,
-  zig_0_13,
+  zig,
   nix-update-script,
 }:
 
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    wrapProgram $out/bin/cargo-lambda --prefix PATH : ${lib.makeBinPath [ zig_0_13 ]}
+    wrapProgram $out/bin/cargo-lambda --prefix PATH : ${lib.makeBinPath [ zig ]}
   '';
 
   env.CARGO_LAMBDA_BUILD_INFO = "(nixpkgs)";
