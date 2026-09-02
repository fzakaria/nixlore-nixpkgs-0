From: "Christopher Harrison" <christopher.harrison@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages_4.chicken: mark for removal
Date: Wed, 02 Sep 2026 16:34:59 +0000
Message-ID: <559203.patch.1dfc2f294819@nixpkgs.nixlore.dev>
In-Reply-To: <559203@nixpkgs.nixlore.dev>
References: <559203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559203/commits/1dfc2f294819f2de27ab717dadaf6cf06845ffb4
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHICKEN 4 is listed as an outdated release in upstream's own manual and has
had no release since 2019; CHICKEN 5 and 6 supersede it, and both are
packaged.  Its Nixpkgs expression is also the odd one out: it predates
deps.toml and update.sh, curates its egg set by hand with egg2nix, and
patches and regenerates the compiler's own sources.

ugarit is the only package in Nixpkgs still using it.  Its author intends to
port it to CHICKEN 6, so this only announces the removal; the set can go once
that port has happened.

The removal problem is handled as a warning by default, so this changes no
derivation and rebuilds nothing.

Suggested by @DerGuteMoritz in NixOS/nixpkgs#552047.

Assisted-by: Claude Code (claude-opus-5[1m])
---
 pkgs/development/compilers/chicken/4/chicken.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/chicken/4/chicken.nix b/pkgs/development/compilers/chicken/4/chicken.nix
index fa96639f85db..a0d41c137c6b 100644
--- a/pkgs/development/compilers/chicken/4/chicken.nix
+++ b/pkgs/development/compilers/chicken/4/chicken.nix
@@ -98,6 +98,12 @@ stdenv.mkDerivation {
   meta = {
     homepage = "http://www.call-cc.org/";
     license = lib.licenses.bsd3;
+    problems.removal = {
+      message = "CHICKEN 4 is an outdated release which upstream no longer supports; use chickenPackages_5 or chickenPackages_6 instead. This set will be removed once ugarit, its only remaining user in Nixpkgs, has been ported to a supported release.";
+      urls = [
+        "https://wiki.call-cc.org/man/4/The%20User's%20Manual#outdated-chicken-release"
+      ];
+    };
     maintainers = with lib.maintainers; [ corngood ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin; # Maybe other Unix
     description = "Portable compiler for the Scheme programming language";
