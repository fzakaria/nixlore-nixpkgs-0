From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gap: enable strictDeps
Date: Mon, 23 Nov 2026 17:01:40 +0000
Message-ID: <592193.patch.b6688a85ae83@nixpkgs.nixlore.dev>
In-Reply-To: <592193@nixpkgs.nixlore.dev>
References: <592193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592193/commits/b6688a85ae83255c55b6e142751db35c8abc7c96
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index df79d66c0feb..dca40581b59a 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   readline,
   gmp,
   pari,
@@ -84,6 +85,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
+    bashNonInteractive
     readline
     gmp
     zlib
@@ -97,6 +99,8 @@ stdenv.mkDerivation rec {
     pari # used at runtime by the alnuth package
   ];
 
+  strictDeps = true;
+
   # "teststandard" is a superset of the tests run by "check". it takes ~20min
   # instead of ~1min. tests are run twice, once with all packages loaded and
   # once without.
