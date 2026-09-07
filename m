From: "Elmo Todurov" <elmo_git@todurov.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-unfuck: use cizra fork
Date: Mon, 07 Sep 2026 14:21:05 +0000
Message-ID: <560901.patch.7f35bd27e864@nixpkgs.nixlore.dev>
In-Reply-To: <560901@nixpkgs.nixlore.dev>
References: <560901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560901/commits/7f35bd27e86432df3012bd79d8259cb908acaa3e
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to cizra's fork, which fixes macro recording.
The original upstream repo is archived and abandoned.

Assisted-by: gpt-5-6-sol
---
 pkgs/games/dwarf-fortress/unfuck.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
index 5d41bf65c60b..9eceacb2e9e4 100644
--- a/pkgs/games/dwarf-fortress/unfuck.nix
+++ b/pkgs/games/dwarf-fortress/unfuck.nix
@@ -34,11 +34,15 @@ let
   unfuck-releases = {
     "0.44.12" = {
       unfuckRelease = "0.44.12";
+      owner = "svenstaro";
+      rev = "0.44.12";
       hash = "sha256-f9vDe3Q3Vl2hFLCPSzYtqyv9rLKBKEnARZTu0MKaX88=";
     };
     "0.47.05" = {
       unfuckRelease = "0.47.05-final";
-      hash = "sha256-kBdzU6KDpODOBP9XHM7lQRIEWUGOj838vXF1FbSr0Xw=";
+      owner = "cizra";
+      rev = "29fddba2ad92039b95d8873b9b05bbded7111fd0";
+      hash = "sha256-ogeHYvyaJMhU3yXMAS0XwJ/H/15H9iXNusnmcbfPWOo=";
     };
   };
 
@@ -54,10 +58,8 @@ stdenv.mkDerivation {
   version = release.unfuckRelease;
 
   src = fetchFromGitHub {
-    owner = "svenstaro";
     repo = "dwarf_fortress_unfuck";
-    rev = release.unfuckRelease;
-    inherit (release) hash;
+    inherit (release) owner rev hash;
   };
 
   patches = lib.optionals (versionOlder release.unfuckRelease "0.47.05") [
@@ -132,6 +134,7 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       numinit
+      cizra
     ];
   };
 }
