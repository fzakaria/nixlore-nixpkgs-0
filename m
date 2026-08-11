From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] stdenv.mkDerivation: drop the nameless inputDerivation guard
Date: Tue, 11 Aug 2026 14:15:53 +0000
Message-ID: <551506.patch.89294aef3062@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/89294aef3062df15efd5240cbff7fc897604788a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `name` is defined unconditionally, `derivationArg ? name` is
always true and the `optionalString` around it can never take its empty
branch. Inline it.

The guard only ever covered derivations that had no name at all, which
`derivation` rejects outright, so nothing reachable relied on it.

`inputDerivation` is untouched:

    hello.inputDerivation.name
    => "inputDerivation-hello-2.12.3"        (both before and after)

    nix-instantiate -A hello.inputDerivation
    => /nix/store/fp171zqikf6493z2j9l0iqkh3wdpmbvw-inputDerivation-hello-2.12.3.drv
       (both before and after)

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/make-derivation.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 9003ba67a1aa..ea99806a697e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -1031,8 +1031,7 @@ let
         inputDerivation = derivation (
           removeAttrs derivationArg attrsToRemoveLast
           // {
-            # Add a name in case the original drv didn't have one
-            name = "inputDerivation" + optionalString (derivationArg ? name) "-${derivationArg.name}";
+            name = "inputDerivation-${derivationArg.name}";
             # This always only has one output
             outputs = [ "out" ];
             # This doesn’t require any system features even if the original
