From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uradvd: clean up .git in src
Date: Tue, 01 Dec 2026 09:39:09 +0000
Message-ID: <596033.patch.1a149ace593b@nixpkgs.nixlore.dev>
In-Reply-To: <596033@nixpkgs.nixlore.dev>
References: <596033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596033/commits/1a149ace593bedf06ca7fe8cab336b18a9974453
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `leaveDotGit` with `fetchgit`, or any of the options that
imply it -- notably including `deepClone = true` -- it's strongly
recommended to delete the `.git` directory entries before the FOD hash
is computed.  Clearly that means that build-time `git` commands will
fail.

`uradvd` expects to compute its version number at build time using `git`
commands, which is clearly incompatible with this ideal.  Avoid the need
to compute the version by providing it explicitly in `makeFlags`.

To ensure the version number we're building continues to match the
upstream version number -- the check that would normally be provided by
`versionCheckHook` but becomes self-referential with this change -- add
a `postCheckout` step during fetching the source.  This validates the
version that would be computed by upstream's Makefile matches the
version string in the Nixpkgs definition.
---
 pkgs/by-name/ur/uradvd/package.nix | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
index 71a0729b5541..56c87994938c 100644
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -2,12 +2,10 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitMinimal,
-  uradvd,
   versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "uradvd";
   version = "r26-1e64364d";
 
@@ -15,13 +13,29 @@ stdenv.mkDerivation {
     owner = "freifunk-gluon";
     repo = "uradvd";
     rev = "1e64364d323acb8c71285a6fb85d384334e7007d";
+    hash = "sha256-2W58QYM6t4IcctL20plidC8m2UzqueCq8tSQmHyrRIQ=";
+
+    # Verify the version we're using is the same as the version that would
+    # normally be computed.  The computation here is taken from the upstream
+    # Makefile.
     deepClone = true;
-    hash = "sha256-+MDhBuCPJ/dcKw4/z4PnXXGoNomIz/0QI32XfLR6fK0=";
+    leaveDotGit = false;
+    postCheckout = ''
+      count="$(git -C "$out" rev-list --count HEAD)"
+      shortrev="$(git -C "$out" rev-parse --short=8 HEAD)"
+      computed_version=r"$count"-"$shortrev"
+      printf 'found: %s\n' "$computed_version" >&2
+      printf 'expected: %s\n' ${lib.escapeShellArg finalAttrs.version} >&2
+      if [[ "$computed_version" != ${lib.escapeShellArg finalAttrs.version} ]]; then
+          echo 'unexpected version mismatch'
+      fi
+    '';
   };
 
-  nativeBuildInputs = [
-    gitMinimal
-  ];
+  # The check in the `src` definition means we can override the way upstream
+  # would calculate the version number and be confident we're not changing
+  # anything.
+  makeFlags = [ "VERSION=${finalAttrs.version}" ];
 
   installPhase = ''
     runHook preInstall
@@ -44,4 +58,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ aiyion ];
     mainProgram = "uradvd";
   };
-}
+})
