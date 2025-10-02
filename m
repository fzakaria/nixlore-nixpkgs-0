From: "Kamil Zaripov" <kamil@zaripov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust/hooks: Fix linking for thumb targets
Date: Thu, 02 Oct 2025 06:24:00 +0000
Message-ID: <447911.patch.c74f3a35705b@nixpkgs.nixlore.dev>
In-Reply-To: <447911@nixpkgs.nixlore.dev>
References: <447911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447911/commits/c74f3a35705b6481d0ed52073e314025bce11baf
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason rustc expect lld linker instead of cc
(https://github.com/rust-lang/rust/blob/4da69dfff1929cc79872b3d05ab7112d84753dba/compiler/rustc_target/src/spec/base/thumb.rs#L35)
for thumbv* targets unlike other targets. Therefore cross compilation
for these targets are broken: gcc do not understand linker args without
-Wl prefix:

    $ nix build
    ...
           > error: linking with `/nix/store/bp791a3wh7b4zqrf4h3vampxpydak7qa-armv7m-unknown-none-eabihf-gcc-wrapper-14.3.0/bin/armv7m-unknown-none-eabihf-cc` failed: exit status: 1
           >   |
           ...
           >   = note: armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '-flavor'
           >           armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '--as-needed'
           >           armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '--eh-frame-hdr'
           >           armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '--gc-sections'; did you mean '--data-sections'?

This can be fixed by giving rustc hint that the linker binary is in fact
gcc using linker-flavor codegen CLI argument.
---
 pkgs/build-support/rust/hooks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 768ad37e2265..d8804d236f45 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -92,6 +92,7 @@
               [
                 ''"-Ctarget-feature=${if stdenv.targetPlatform.isStatic then "+" else "-"}crt-static"''
               ]
+              ++ lib.optional (lib.strings.hasPrefix "thumbv" stdenv.targetPlatform.rust.rustcTarget) ''"-Clinker-flavor=gcc"''
               ++ lib.optional (!stdenv.targetPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
             )
           } ]
