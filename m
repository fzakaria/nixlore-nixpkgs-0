From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procmail: pin gcc builds to gcc14
Date: Mon, 09 Feb 2026 15:13:43 +0000
Message-ID: <488757.patch.b76f875ef50e@nixpkgs.nixlore.dev>
In-Reply-To: <488757@nixpkgs.nixlore.dev>
References: <488757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488757/commits/b76f875ef50ea57d74880f10d2df9e89c63a92fa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream code hasn't been maintained in years and broke on the gcc15
update.
---
 pkgs/by-name/pr/procmail/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/procmail/package.nix b/pkgs/by-name/pr/procmail/package.nix
index 824ef2cb7ae1..19041cefc29f 100644
--- a/pkgs/by-name/pr/procmail/package.nix
+++ b/pkgs/by-name/pr/procmail/package.nix
@@ -1,10 +1,15 @@
 {
   lib,
   stdenv,
+  gcc14Stdenv,
   fetchurl,
   fetchpatch,
   buildPackages,
-}:
+}@args:
+
+let
+  stdenv = if args.stdenv.cc.isGNU then gcc14Stdenv else args.stdenv;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "procmail";
