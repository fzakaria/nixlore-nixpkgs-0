From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/darwin: move the libiconv alias assertion into tests.stdenv
Date: Sun, 09 Aug 2026 21:54:10 +0000
Message-ID: <550915.patch.f8b9b7a087bf@nixpkgs.nixlore.dev>
In-Reply-To: <550915@nixpkgs.nixlore.dev>
References: <550915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550915/commits/f8b9b7a087bf5a1c7358639e49af995a41d10c9f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final stage asserted

    assert prevStage.libiconv == prevStage.darwin.libiconv;

On Darwin `libiconv` is `darwin.libiconv`, so this compares a value with
itself. Nix does not notice: `eqValues` short-circuits only on pointer
identity of the two value slots, and these are two slots that resolve to
one attribute set. It therefore falls through to the derivation case,
which compares `outPath`.

`lib.extendDerivation` guards `outPath` behind the derivation's validity,
which reads `config.allowUnfree`, so the assertion demanded a `config`
option while the package set was still being assembled. When `config` is a
function it is passed `pkgs`, and the loop closes:

    (import <nixpkgs> {
      system = "aarch64-darwin";
      config = { pkgs, lib, ... }: { allowUnfree = lib.isAttrs pkgs; };
    }).config.allowUnfree

failed with an infinite recursion on Darwin while evaluating on Linux,
whose stdenv never forces a derivation that early. It now evaluates on
both.

Keep checking the invariant, from `tests.stdenv` instead. By then the
package set is complete, so forcing `outPath` is just a read.
The other twelve assertions in the stage read `passthru` and
`stdenv.cc.cc`, which are ungated, and stay where they are.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/darwin/default.nix | 3 ---
 pkgs/test/stdenv/default.nix   | 7 +++++++
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 208f11551127..af853e04bfb2 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1177,9 +1177,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert isFromNixpkgs prevStage.binutils-unwrapped.src;
     assert isBuiltByNixpkgsCompiler prevStage.curl;
 
-    # libiconv should be an alias for darwin.libiconv
-    assert prevStage.libiconv == prevStage.darwin.libiconv;
-
     {
       inherit (prevStage) config overlays stdenv;
     }
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index d15c5021422a..a9d7d338c209 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -249,6 +249,13 @@ in
     }
   );
 
+  # `libiconv` should be an alias for `darwin.libiconv`. Checked here and not in
+  # the Darwin stdenv because comparing derivations forces `outPath`, which is
+  # guarded behind validity, which reads `config` — a cycle during bootstrap.
+  darwin-libiconv-alias =
+    assert stdenv.hostPlatform.isDarwin -> pkgs.libiconv == pkgs.darwin.libiconv;
+    pkgs.emptyFile;
+
   outputs-no-out =
     runCommand "outputs-no-out-assert"
       {
