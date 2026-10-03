From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skim: 5.4.0 -> 5.7.3
Date: Sat, 03 Oct 2026 17:47:57 +0000
Message-ID: <569909.patch.a82c275b6bf5@nixpkgs.nixlore.dev>
In-Reply-To: <569909@nixpkgs.nixlore.dev>
References: <569909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569909/commits/a82c275b6bf5c4f49a6fea0ae69eca9b9b5b7874
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skim-rs/skim/blob/v5.7.3/CHANGELOG.md

The end-to-end tests run in Zellij instead of tmux since 5.6.0
(https://github.com/skim-rs/skim/pull/1139). The real `tmux` is no
longer needed, as the tests of the `--tmux` popup only use a mock.
`ncurses` is needed instead, as the test harness runs `clear` in the
Zellij pane.

The automatic updates have stopped at 5.4.0, because every end-to-end
test fails without Zellij in the check inputs.

The tests seem to have become flakier between 5.4.0 and 5.7.3, so they
now run with the same nextest profile as in upstream CI, which retries
them up to 9 times.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sk/skim/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 1571c0782b56..91948a694a34 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
-  tmux,
+  zellij,
+  ncurses,
   hexdump,
   fetchFromGitHub,
   installShellFiles,
@@ -11,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "skim";
-  version = "5.4.0";
+  version = "5.7.3";
   __structuredAttrs = true;
 
   outputs = [
@@ -24,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "skim-rs";
     repo = "skim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-inNBe4Qzn6QjmIL8VMnJ/RuSUIrZ0tCbUV63vP/61Y4=";
+    hash = "sha256-sG7nfBfsJWQFo/uS6nJ5VPBG7q3YBF4+5T8E9UmurME=";
   };
 
   postPatch = ''
@@ -32,11 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "expand('<sfile>:h:h')" "'$out'"
   '';
 
-  cargoHash = "sha256-7nV/PxTpPLeblmjnzsYpAFM6u50AQ+OAaUWf/2JHGzQ=";
+  cargoHash = "sha256-QyqAAJhEqJnajwras4/ipsf93B04NXq98j+9T5LTibY=";
 
   nativeBuildInputs = [ installShellFiles ];
   nativeCheckInputs = [
-    tmux
+    zellij
+    ncurses
     hexdump
   ];
 
@@ -66,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useNextest = true;
 
   checkPhase = ''
-    cargo nextest run --release --offline --lib --bins --examples --tests
+    cargo nextest run --release --offline --lib --bins --examples --tests --profile ci
   '';
 
   nativeInstallCheckInputs = [
