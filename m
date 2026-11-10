From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-web: add missing build input sqlite
Date: Tue, 10 Nov 2026 02:31:25 +0000
Message-ID: <585874.patch.4344fd8b2279@nixpkgs.nixlore.dev>
In-Reply-To: <585874@nixpkgs.nixlore.dev>
References: <585874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585874/commits/4344fd8b22795aa97a6016acae15e456db60d503
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
   Compiling sqlx-macros v0.7.4
error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc" "-Wl,--version-script=/build/source/target/release/deps/rustcTF7fY1/list" "-Wl,--no-undefined-version" "-m>
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

error: could not compile `sqlx-macros` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
---
 pkgs/by-name/ni/nix-web/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
index 339a85f4789c..a6bafa854646 100644
--- a/pkgs/by-name/ni/nix-web/package.nix
+++ b/pkgs/by-name/ni/nix-web/package.nix
@@ -7,6 +7,7 @@
   openssl,
   nixVersions,
   nixPackage ? nixVersions.stable,
+  sqlite,
 }:
 
 let
@@ -29,7 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-PfbDod1vQDnWqbhRgXbOvidxGWIXIe7XIgqiLVbovh0=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = lib.optional (!stdenv.hostPlatform.isDarwin) openssl;
+  buildInputs = (lib.optional (!stdenv.hostPlatform.isDarwin) openssl) ++ [
+    sqlite
+  ];
 
   postPatch = ''
     substituteInPlace nix-web/nix-web.service \
