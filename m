From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-msrv: use system aws-lc
Date: Sat, 31 Oct 2026 17:14:32 +0000
Message-ID: <581472.patch.39e1a751986d@nixpkgs.nixlore.dev>
In-Reply-To: <581472@nixpkgs.nixlore.dev>
References: <581472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581472/commits/39e1a751986da9c4188c62016e414ee6688eeffd
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, incl. aws-lc. this fixes
the build on current staging-next.

removal of openssl: cargo-msrv already does not depend on openssl; they
seem to have switched to rustls at some point.
```console
$ ldd /nix/store/4mz7mksrxqxvx82zn30xmjbr43q2n2id-cargo-msrv-0.19.6/bin/.cargo-msrv-wrapped
        linux-vdso.so.1 (0x00007f1aa6e3f000)
        libgcc_s.so.1 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007f1aa6e09000)
        libm.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libm.so.6 (0x00007f1aa5edf000)
        libc.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 (0x00007f1aa5c00000)
        /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007f1aa6e41000)
```
---
 pkgs/by-name/ca/cargo-msrv/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-msrv/package.nix b/pkgs/by-name/ca/cargo-msrv/package.nix
index 98292d8b0159..33fb4784ef4f 100644
--- a/pkgs/by-name/ca/cargo-msrv/package.nix
+++ b/pkgs/by-name/ca/cargo-msrv/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   rustup,
-  openssl,
-  stdenv,
+  aws-lc,
   makeWrapper,
   nix-update-script,
 }:
@@ -30,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Integration tests fail
   doCheck = false;
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+  buildInputs = [ aws-lc ];
 
   nativeBuildInputs = [
     pkg-config
