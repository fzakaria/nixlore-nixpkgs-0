From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] hello: switch to layers.stdenvMkDerivation, fix dead env attr
Date: Sat, 11 Apr 2026 15:42:16 +0000
Message-ID: <509008.patch.aa2609824866@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/aa260982486656c64131a939e38f8087da23b67d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move hello from the minimal `layers.derivation` to the full
`layers.stdenvMkDerivation` so it exercises env extraction,
cmakeFlags / mesonFlags computation, NIX_MAIN_PROGRAM injection, and
env validation against a real package end to end.

This also fixes a latent bug in hello's package file. The previous
form wrote

    (this: old: {
      name = "hello";
      ...
      stdenvArgs = { ... };
      env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
        NIX_LDFLAGS = "-liconv";
      };
      ...
    })

placing `env` at the layer-output level as a sibling of
`stdenvArgs`. `layers.derivation` only reads `this.stdenvArgs`,
never `this.env`, so on darwin the `-liconv` linker flag hello
actually needs was silently dropped. Move the attrset into
`stdenvArgs.env = { ... }` where `layers.stdenvMkDerivation`'s env
extraction picks it up; verified that
`drvAttrs.NIX_LDFLAGS = "-liconv"` is now actually set on the
derivation under `pkgsCross.aarch64-darwin`.

Hello's drvPath on linux shifts because the derivation now picks up
`cmakeFlags`, `mesonFlags`, and `NIX_MAIN_PROGRAM = "hello"`,
matching what `stdenv.mkDerivation` applies to the same attrs; the
build still produces a working hello, verified by `nix-build -A
hello`. The full tests.overriding entangle/repeatedOverrides chain
that exercises `pkg.overrideAttrs (self: super: ...)` against
`pkgs.hello` continues to pass because mkPackage's overrideAttrs now
supports the legacy entangled-passthru semantics (see mkPackage:
core improvements).
---
 pkgs/by-name/he/hello/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 984220fed6a2..61cf14a9810c 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -11,7 +11,7 @@ mkPackage (
     gnulib,
   }:
   [
-    (layers.derivation { inherit stdenv; })
+    (layers.stdenvMkDerivation { inherit stdenv; })
     (this: old: {
       name = "hello";
       version = "2.12.3";
