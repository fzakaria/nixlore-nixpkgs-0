From: =?utf-8?q?B=E1=B4=87=C9=AA=CA=8F=E1=B4=80=C9=B4_Shu?= <linshu1729@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pebl: apply suggestions from code review
Date: Sun, 01 Mar 2026 02:25:48 +0000
Message-ID: <495398.patch.ed957037f559@nixpkgs.nixlore.dev>
In-Reply-To: <495398@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398/commits/ed957037f5592a07851ebb6e7ea092139e5c36e8
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 pkgs/by-name/pe/pebl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
index dec6063e61c3..2b40aa99fe4a 100644
--- a/pkgs/by-name/pe/pebl/package.nix
+++ b/pkgs/by-name/pe/pebl/package.nix
@@ -12,14 +12,14 @@
   libpng,
 }:
 
-clangStdenv.mkDerivation (finalAttrs: rec {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "pebl";
   version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "stmueller";
-    repo = pname;
-    tag = version;
+    repo = "pebl";
+    tag = finalAttrs.version;
     hash = "sha256-5BJUY4HHcWSzkPEuZRY9eguLJT5OTVMMqzzcnB9XSts=";
   };
 
@@ -47,7 +47,7 @@ clangStdenv.mkDerivation (finalAttrs: rec {
   installFlags = [ "PREFIX=${placeholder "out"}/" ];
 
   meta = {
-    description = "Psychology Experiment Building Language";
+    description = "Free cross-platform system for designing psychological experiments";
     license = lib.licenses.gpl2Plus;
     mainProgram = "pebl2";
     maintainers = with lib.maintainers; [ sauricat ];
