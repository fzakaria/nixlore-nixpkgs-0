From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.exifr: propagate perl and exiftool
Date: Tue, 08 Dec 2026 11:17:16 +0000
Message-ID: <599195.patch.1efc333ad02d@nixpkgs.nixlore.dev>
In-Reply-To: <599195@nixpkgs.nixlore.dev>
References: <599195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599195/commits/1efc333ad02de4648c222d6c551c282f752e89bb
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..c4bec1d12c0c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2667,6 +2667,10 @@ let
     dbarts = old.dbarts.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
 
     exifr = old.exifr.overrideAttrs (attrs: {
+      propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [
+        pkgs.perl
+        pkgs.exiftool
+      ];
       postPatch = ''
         for f in .onLoad .onAttach ; do
           substituteInPlace R/load_hook.R \
