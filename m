From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/console: build xkb-console-keymap on build platform
Date: Wed, 06 May 2026 10:13:27 +0000
Message-ID: <517253.patch.7191d16724b3@nixpkgs.nixlore.dev>
In-Reply-To: <517253@nixpkgs.nixlore.dev>
References: <517253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517253/commits/7191d16724b3a451869da159b63f14570ef9aecd
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.runCommand` produces a derivation with `system =
stdenv.hostPlatform.system`. In a cross build (`nixpkgs.crossSystem`
set, or any build host that differs from the target host) this means
the assembly drv is host-platform — the build host cannot run it
without binfmt or a remote builder.

The body already invokes `${pkgs.buildPackages.ckbcomp}/bin/ckbcomp`
(build-platform binary), and the output is an arch-independent text
keymap consumed by systemd-vconsole-setup at first boot. Switching
the runner to `pkgs.buildPackages.runCommand` keeps the assembly
on the build platform alongside the binary it executes.

In a native build `pkgs.buildPackages == pkgs`, so the derivation
is identical (same hash, same content). Verified: native eval and
build produce the same keymap content; cross eval now emits
`system = x86_64-linux` instead of `system = aarch64-linux` for an
x86_64-build/aarch64-host configuration.
---
 nixos/modules/config/console.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 74653918f893..c94753cedd88 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -143,7 +143,13 @@ in
           inherit (config.services.xserver) xkb;
         in
         lib.mkIf cfg.useXkbConfig (
-          pkgs.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
+          # `buildPackages.runCommand` so the assembly derivation is built on
+          # the build platform; the `ckbcomp` binary already comes from
+          # `buildPackages` and the output is an arch-independent text keymap.
+          # Identical to `pkgs.runCommand` for native builds (`buildPackages
+          # == pkgs`); fixes cross builds where the host-platform runner
+          # cannot execute on the build host.
+          pkgs.buildPackages.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
             '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
               ${
                 lib.optionalString (
