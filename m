From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] git: drop obsolete cross RUST_TARGET_DIR substitution
Date: Mon, 28 Sep 2026 17:43:32 +0000
Message-ID: <567961.patch.885841efdf49@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/885841efdf491abdad7893f474676a85dc6a7a35
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git 2.56.0 no longer has a `RUST_TARGET_DIR` variable in its Makefile,
so the `--replace-fail` substitution broke every cross and static build
with `rustSupport` enabled.  Upstream now derives the library path from
`CARGO_BUILD_TARGET` itself:

    RUST_LIB = target$(if $(CARGO_BUILD_TARGET),/$(CARGO_BUILD_TARGET))/...

and we already export `CARGO_BUILD_TARGET` when cross-compiling, so the
substitution can simply go.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 56eaf458c8cb..68e7a6addcb7 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -153,11 +153,6 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace "$x" \
         --subst-var-by ssh "${openssh}/bin/ssh"
     done
-  ''
-  + lib.optionalString (rustSupport && (stdenv.buildPlatform != stdenv.hostPlatform)) ''
-    substituteInPlace Makefile \
-      --replace-fail "RUST_TARGET_DIR = target/" \
-                     "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.cargoShortTarget}/"
   '';
 
   nativeBuildInputs = [
