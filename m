From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] patchelf: 0.15.2 -> 0.19.1
Date: Fri, 26 Jun 2026 16:51:54 +0000
Message-ID: <535735.patch.29607508b9c3@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735/commits/29607508b9c3a89a8001dda3c3597136fd31dbeb
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.19.x clears the regressions that kept the default pinned at 0.15.2:
PT_LOAD alignment on --set-rpath (NixOS/patchelf#528), the in-place
PHT-growth collision check (NixOS/patchelf#643), and the .dynamic
DT_INIT/DT_FINI/*_ARRAY fixup on relocation (NixOS/patchelf#639). It
also adds --build-resolution-cache, including two follow-ups
(NixOS/patchelf#658, NixOS/patchelf#659) that record run-path
components unresolvable at patch time (empty, relative, or naming
directories absent in the build sandbox such as /run/opengl-driver/lib)
as "?" search hints, so a note's exact entry from a later directory
cannot invert RUNPATH precedence for runtime-populated directories.
Mass rebuild: patchelf is in stdenv.

https://github.com/NixOS/patchelf/releases/tag/0.19.1

Keep doCheck off in the derivation itself, since patchelf sits on the
stdenv bootstrap path that every build depends on, and expose the suite
through passthru.tests so CI still exercises it out of band.

Gate that job on the platform rather than on stdenv.name as the old
doCheck did. pkgs.patchelf is pinned to the bootstrap stdenv by the
final stage's overrides, so its stdenv.name is
"bootstrap-stage4-stdenv-linux", and the old `stdenv.name ==
"stdenv-linux"` condition was therefore never true for it: the suite has
in fact been dead for the default patchelf rather than merely skipped
outside a plain Linux stdenv, which is what the old comment about
failing 8 of 24 tests implied. Cross needs no gate of its own, since
mkDerivation already computes doCheck && canExecuteHostOnBuild, which is
false there.

nix-build -A patchelf.tests.makecheck runs the suite on the bootstrap
stdenv and passes: 69 total, 65 pass, 4 skip, 0 fail, 0 error.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5, Claude Opus 5)
Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 .../tools/misc/patchelf/default.nix           | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 086e18e94185..c26a5acae101 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  # Tests
+  patchelf,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -11,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "patchelf";
-  version = "0.15.2";
+  version = "0.19.1";
 
   src = fetchurl {
     url = "https://github.com/NixOS/${pname}/releases/download/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+    sha256 = "sha256-LM4B3pNlOCn2q2iiDC7CdeHACpRhEHBKJ+ko0ubohxY=";
   };
 
   strictDeps = true;
@@ -24,8 +26,21 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # fails 8 out of 24 tests, problems when loading libc.so.6
-  doCheck = stdenv.name == "stdenv-linux";
+  # patchelf is part of the stdenv bootstrap, so enabling checks here would run
+  # the test suite on the critical path that every build depends on. Keep it off
+  # and run the suite out-of-band: passthru.tests rebuilds patchelf with checks
+  # enabled, so CI still exercises them without slowing the bootstrap.
+  doCheck = false;
+
+  # The suite is ELF-specific and fails outside Linux, so gate on the platform
+  # rather than on stdenv.name as the old doCheck did: pkgs.patchelf is pinned
+  # to the bootstrap stdenv, which never carried that name, so the old
+  # condition silently disabled the tests everywhere. Cross needs no gate of
+  # its own, since mkDerivation already forces doCheck off when the host cannot
+  # execute on the builder.
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    makecheck = patchelf.overrideAttrs { doCheck = true; };
+  };
 
   meta = {
     homepage = "https://github.com/NixOS/patchelf";
