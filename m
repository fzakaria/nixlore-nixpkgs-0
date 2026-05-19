From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnatspec: 0.3.0 -> 0.3.3
Date: Tue, 19 May 2026 21:08:45 +0000
Message-ID: <522070.patch.2467b96f145c@nixpkgs.nixlore.dev>
In-Reply-To: <522070@nixpkgs.nixlore.dev>
References: <522070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522070/commits/2467b96f145cb7d228c141b09f913afa07ad2be2
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnatspec/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libnatspec/package.nix b/pkgs/by-name/li/libnatspec/package.nix
index fea1dd1f797b..c94ae97bc476 100644
--- a/pkgs/by-name/li/libnatspec/package.nix
+++ b/pkgs/by-name/li/libnatspec/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook,
   popt,
   libiconv,
@@ -9,11 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnatspec";
-  version = "0.3.0";
+  version = "0.3.3";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/natspec/libnatspec-${finalAttrs.version}.tar.bz2";
-    sha256 = "0wffxjlc8svilwmrcg3crddpfrpv35mzzjgchf8ygqsvwbrbb3b7";
+  src = fetchFromGitHub {
+    owner = "Etersoft";
+    repo = "libnatspec";
+    rev = "0.3.3-alt1";
+    hash = "sha256-lg3kjrvv7G+nX6xlR7TQKvXqQJFcQTHarSpD0qYLZsw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -27,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ libiconv ];
 
   meta = {
-    homepage = "https://natspec.sourceforge.net/";
+    homepage = "https://github.com/Etersoft/libnatspec";
     description = "Library intended to smooth national specificities in using of programs";
     mainProgram = "natspec";
     platforms = lib.platforms.unix;
