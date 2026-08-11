From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] stdenv.mkDerivation: fix inverted fixed-output host suffix condition
Date: Tue, 11 Aug 2026 14:15:50 +0000
Message-ID: <551506.patch.b986f96518da@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/b986f96518da6b5ae8cc4b2e73ca26497df37b93
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed-output derivations built with a CC stdenv got the cross host
suffix appended exactly when they should not have, and lost it exactly
when they should have kept it.

218d4dc154fa introduced the rule as an implication:

    runtimeSensativeIfFixedOutput = fixedOutputDrv -> !noNonNativeDeps;

that is, add the suffix unless this is a fixed-output derivation
*without* non-native dependencies.  a56fe056ece1 rewrote it in negated
form while adding the missing-compiler case:

    dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || stdenv.cc == null;

The correct negation of `!FOD || hasDeps` is `FOD && noDeps`, so that `!`
should not be there.  efa31b9d8b44 later applied De Morgan to the
already-inverted expression, faithfully preserving the flip.  Restore the
original meaning by testing for non-empty dependency lists.

The stdenvHasCC guard hid this for most of the tree: in a cross closure
of hello, git, python3, ripgrep and fzf, 484 of 485 fixed-output
derivations never reach the clause at all, because fetchurl and friends
build on stdenvNoCC.  The exception is buildGoModule, whose vendor
derivation combines `stdenv.mkDerivation` with `outputHash`:

    fzf-0.74.2-go-modules-aarch64-unknown-linux-gnu
      outputs.out.hash      = sha256-NojjUf/3c4q4B96eQ/qcI+GdRvHakHUyMRaQ6/IZpEw=
      buildInputs           = ""
      propagatedBuildInputs = ""
      depsBuildTarget       = ""
      depsTargetTarget      = ""

No non-native dependencies, yet suffixed.  A fixed-output store path is
derived from the hash *and* the name, and nixpkgs pins a single
vendorHash per package regardless of target, so the identical module set
is currently materialised under a separate store path for every cross
target -- the sharing loss 218d4dc154fa set out to prevent.  2974 files
call buildGoModule.

After this change:

    fzf-0.74.2-go-modules-aarch64-unknown-linux-gnu
      -> fzf-0.74.2-go-modules

Native builds cannot be affected: hostSuffixNecessary is false when
hostPlatform == buildPlatform, so the clause is unreachable, and
`nix-instantiate -A hello` yields an identical .drv before and after.
The rebuild is confined to cross-compiled fixed-output derivations built
with a CC stdenv, plus their dependents.  Dropping the suffix cannot
cause a collision: the single pinned vendorHash already asserts the
content is target-independent, so the paths that now merge held
identical NARs.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/make-derivation.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..8649e10210ac 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -659,15 +659,14 @@ let
                 hostSuffixNecessary
                 && (
                   !(attrs ? outputHash)
-                  ||
-                    depsBuildTarget == [ ]
-                    && depsBuildTargetPropagated == [ ]
-                    && depsHostHost == [ ]
-                    && depsHostHostPropagated == [ ]
-                    && buildInputs == [ ]
-                    && propagatedBuildInputs == [ ]
-                    && depsTargetTarget == [ ]
-                    && depsTargetTargetPropagated == [ ]
+                  || depsBuildTarget != [ ]
+                  || depsBuildTargetPropagated != [ ]
+                  || depsHostHost != [ ]
+                  || depsHostHostPropagated != [ ]
+                  || buildInputs != [ ]
+                  || propagatedBuildInputs != [ ]
+                  || depsTargetTarget != [ ]
+                  || depsTargetTargetPropagated != [ ]
 
                 )
               ) stdenvHostSuffix;
