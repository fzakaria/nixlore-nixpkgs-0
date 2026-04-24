From: "VarNepvius" <14352929+VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oxygenfonts: Change source to archive from invent.kde.org
Date: Fri, 24 Apr 2026 01:49:23 +0000
Message-ID: <512963.patch.012a27656625@nixpkgs.nixlore.dev>
In-Reply-To: <512963@nixpkgs.nixlore.dev>
References: <512963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963/commits/012a27656625e616a5378f3e8b2df9e4ecd60580
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simplifies the build, as the previous source included files that
are installed by installFonts, but are undesirable (a “web font” that
is not a woff, conflicting versions of Oxygen Sans, unhinted and OTF
fonts that are used only as “src”)
---
 pkgs/by-name/ox/oxygenfonts/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ox/oxygenfonts/package.nix b/pkgs/by-name/ox/oxygenfonts/package.nix
index 4a22cfa919b8..86768150708e 100644
--- a/pkgs/by-name/ox/oxygenfonts/package.nix
+++ b/pkgs/by-name/ox/oxygenfonts/package.nix
@@ -1,19 +1,17 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromGitHub,
+  fetchzip,
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "oxygenfonts";
-  version = "20160824";
+  version = "5.4.3";
 
-  src = fetchFromGitHub {
-    owner = "vernnobile";
-    repo = "oxygenFont";
-    rev = "62db0ebe3488c936406685485071a54e3d18473b";
-    hash = "sha256-0LKq8nChkDAb6U1sOUyga/DvzpDmIjoRn+2PB9rok4w=";
+  src = fetchzip {
+    url = "https://invent.kde.org/unmaintained/oxygen-fonts/-/archive/v${finalAttrs.version}/oxygen-fonts-v${finalAttrs.version}.zip";
+    hash = "sha256-N8fU5/iqgtFqaqdGuqbEVDsFCmVcHXLodo/T5NZMu8U=";
   };
 
   nativeBuildInputs = [ installFonts ];
@@ -50,4 +48,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ VarNepvius ];
     platforms = lib.platforms.all;
   };
-}
+})
