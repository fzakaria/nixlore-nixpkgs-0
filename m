From: "Sewer56" <sewer56lol@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Sun, 20 Jul 2025 17:34:47 +0000
Message-ID: <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
In-Reply-To: <426978@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978/commits/e06e3d5d137bded2a0da433bbbbf39e723142419
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/catppuccin/papirus-folders/commit/fcf96737fffc343a1bf129732c37d19f2d77fa5c
To https://github.com/catppuccin/papirus-folders/commit/f83671d17ea67e335b34f8028a7e6d78bca735d7

The most important change is the removal of the `papirus-folders` script from upstream.

Upstream now says “fetch it from papirus-folders.”
---
 .../ca/catppuccin-papirus-folders/package.nix | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
index be452d0de4d8..24cc66cda7ec 100644
--- a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
+++ b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
@@ -2,7 +2,9 @@
   stdenvNoCC,
   lib,
   fetchFromGitHub,
+  fetchurl,
   gtk3,
+  getent,
   papirus-icon-theme,
   flavor ? "mocha",
   accent ? "blue",
@@ -31,27 +33,42 @@ let
     "mocha"
   ];
   pname = "catppuccin-papirus-folders";
+
+  # Fetch the papirus-folders script from upstream
+  # Per instructions in the papirus-folders project.
+  papirus-folders-rev = "0f838ee5679229e3a3e97e3b333c222c9e9615b4";
+  papirus-folders-script = fetchurl {
+    url = "https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-folders/${papirus-folders-rev}/papirus-folders";
+    sha256 = "sha256-NJpXdf1ymnvQzRwUl3OalLzs3sXWVFTp5jN2B3vtUk0=";
+    executable = true;
+  };
 in
 lib.checkListOfEnum "${pname}: accent colors" validAccents [ accent ] lib.checkListOfEnum
   "${pname}: flavors"
   validFlavors
   [ flavor ]
-
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2023-08-02";
+    version = "0-unstable-2024-08-06";
 
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "papirus-folders";
-      rev = "fcf96737fffc343a1bf129732c37d19f2d77fa5c";
-      sha256 = "sha256-3yjIGzN+/moP2OVGDIAy4zPqUroSjx3c2mJjdZGhTsY=";
+      rev = "f83671d17ea67e335b34f8028a7e6d78bca735d7";
+      sha256 = "sha256-FiZdwzsaMhS+5EYTcVU1LVax2H1FidQw97xZklNH2R4=";
     };
 
-    nativeBuildInputs = [ gtk3 ];
+    # This takes a horribly long time, and there's nothing to fixup in
+    # this package.
+    dontFixup = true;
+    nativeBuildInputs = [
+      gtk3
+      getent
+    ];
 
     postPatch = ''
+      cp ${papirus-folders-script} ./papirus-folders
       patchShebangs ./papirus-folders
     '';
 
