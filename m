From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] stdenv.mkDerivation: correct the host suffix comments
Date: Tue, 11 Aug 2026 14:15:51 +0000
Message-ID: <551506.patch.ffeae1953004@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/ffeae195300400412dbfa83390cd0115b454d5f6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both comments around the name suffixes had drifted from the code.

The fixed-output note explained *what* to do but not *why* it matters.
Spell out that a fixed-output store path is derived from the name as
well as the hash, which is what makes a per-target rename fork identical
content across store paths. Also fix "side-affects".

The staticMarker note proposed moving the hostSuffix before the version
as a way to make the marker redundant. That move landed five years ago
in b0c26d2c4038, so the stated precondition already holds, and the host
suffix does disambiguate on its own for anything built with a CC stdenv:

    pkgsStatic.hello.name
    => "hello-static-x86_64-unknown-linux-musl-2.12.3"

The marker still cannot simply be dropped, though: stdenvNoCC packages
never get a hostSuffix, since hostSuffixNecessary requires stdenvHasCC,
so for them the marker remains the only disambiguator. Record that
rather than leaving a proposal that reads as outstanding.

Comments only; `nix-instantiate -A hello` is unchanged at
/nix/store/v953s1650bpjdv5hva7xryl7bbaac7sw-hello-2.12.3.drv.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/make-derivation.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8649e10210ac..8136bc76c16d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -652,9 +652,11 @@ let
             let
               # Indicate the host platform of the derivation if cross compiling.
               # Fixed-output derivations like source tarballs shouldn't get a host
-              # suffix. But we have some weird ones with run-time deps that are
-              # just used for their side-affects. Those might as well since the
-              # hash can't be the same. See #32986.
+              # suffix: their store path is derived from the name as well as the
+              # hash, so renaming them per target forks identical content across
+              # store paths. But we have some weird ones with run-time deps that
+              # are just used for their side-effects. Those might as well since
+              # the hash can't be the same. See #32986.
               hostSuffix = optionalString (
                 hostSuffixNecessary
                 && (
@@ -672,10 +674,13 @@ let
               ) stdenvHostSuffix;
 
               # Disambiguate statically built packages. This was originally
-              # introduce as a means to prevent nix-env to get confused between
-              # nix and nixStatic. This should be also achieved by moving the
-              # hostSuffix before the version, so we could contemplate removing
-              # it again.
+              # introduced as a means to prevent nix-env from getting confused
+              # between nix and nixStatic. The hostSuffix has since moved before
+              # the version, which already disambiguates anything built with a
+              # CC stdenv: pkgsStatic.hello is
+              # hello-static-x86_64-unknown-linux-musl-2.12.3. stdenvNoCC
+              # packages never get a hostSuffix though, so the marker is still
+              # their only disambiguator.
               staticMarker = stdenvStaticMarker;
             in
             sanitizeDerivationName (
