From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeModulesClosure: build assembly drv on the build platform
Date: Wed, 06 May 2026 10:13:57 +0000
Message-ID: <517254.patch.ac3e0c772e6e@nixpkgs.nixlore.dev>
In-Reply-To: <517254@nixpkgs.nixlore.dev>
References: <517254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517254/commits/ac3e0c772e6e520e730cf0e78f51936390b0bfaf
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenvNoCC.mkDerivation` produces a derivation with `system =
hostPlatform.system`. In a cross build the build host cannot realise
the resulting `kernel-shrunk` drv without binfmt or a remote builder
of the host platform — even though the work performed by
`./modules-closure.sh` is just reading ELF metadata from kernel
modules and emitting text files (`modules.dep`, `modules.builtin*`),
which is architecture-independent.

Switch to `buildPackages.stdenvNoCC.mkDerivation` so the assembly
runs on the build platform. `kmod` and `nukeReferences` are listed
in `nativeBuildInputs` and are auto-spliced to their build-platform
variants in cross builds, so the script's `modprobe`/`depmod`
invocations execute natively on the build host. The kernel modules
themselves remain host-arch and are referenced (not executed) by the
script.

In native builds `buildPackages == self`, so the derivation is
referentially identical (verified: same drvPath
b9vw5pwfn3vgp6chw6kbqv1q4qjz84iz-linux-6.18.26-shrunk.drv on
x86_64-linux native before and after).
---
 pkgs/build-support/kernel/modules-closure.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
index 611c01abe018..8c4711da541c 100644
--- a/pkgs/build-support/kernel/modules-closure.nix
+++ b/pkgs/build-support/kernel/modules-closure.nix
@@ -4,7 +4,7 @@
 # Also generate an appropriate modules.dep.
 
 {
-  stdenvNoCC,
+  buildPackages,
   kernel,
   firmware,
   nukeReferences,
@@ -14,7 +14,13 @@
   extraFirmwarePaths ? [ ],
 }:
 
-stdenvNoCC.mkDerivation {
+# `buildPackages.stdenvNoCC.mkDerivation` so the assembly derivation is
+# built on the build platform; the script reads ELF metadata from kernel
+# modules and emits text (modules.dep, symbol info), which is
+# arch-independent. `kmod`/`nukeReferences` are listed as nativeBuildInputs
+# and will be auto-spliced to their build-platform variants in cross builds.
+# In native builds `buildPackages == self`, so the derivation is identical.
+buildPackages.stdenvNoCC.mkDerivation {
   name = kernel.name + "-shrunk";
   builder = ./modules-closure.sh;
   nativeBuildInputs = [
