From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] flex: use --replace-fail
Date: Wed, 12 Aug 2026 18:43:02 +0000
Message-ID: <552007.patch.5ace1907b2ba@nixpkgs.nixlore.dev>
In-Reply-To: <552007@nixpkgs.nixlore.dev>
References: <552007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552007/commits/5ace1907b2ba8b4e0f615528f7300e03c097cd9b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index 9a0e13199255..420322fa2e3e 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -41,9 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tests
   ''
   + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace Makefile.in --replace "tests" " "
+    substituteInPlace Makefile.in --replace-fail "tests" " "
 
-    substituteInPlace doc/Makefile.am --replace 'flex.1: $(top_srcdir)/configure.ac' 'flex.1: '
+    substituteInPlace doc/Makefile.am --replace-fail 'flex.1: $(top_srcdir)/configure.ac' 'flex.1: '
   '';
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
