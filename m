From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloud31Packages.apps.memories: replace any exiftool version
Date: Fri, 15 Aug 2025 16:04:57 +0000
Message-ID: <434008.patch.877a6e386169@nixpkgs.nixlore.dev>
In-Reply-To: <434008@nixpkgs.nixlore.dev>
References: <434008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434008/commits/877a6e38616974648a4d50ee2e5ff0df7e4aa1a4
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit, the memories app was hardcoded to use exiftool
version 12.70.
---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index a6336c14d4b6..40cb08d277c2 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   lib,
   replaceVars,
+  php83,
 
   ncVersion,
 }:
@@ -73,8 +74,9 @@ stdenv.mkDerivation rec {
     rm appinfo/signature.json
     rm -rf bin-ext/
 
+    sed -i 's/EXIFTOOL_VER = .*/EXIFTOOL_VER = @;/' lib/Service/BinExt.php
     substituteInPlace lib/Service/BinExt.php \
-      --replace-fail "EXIFTOOL_VER = '12.70'" "EXIFTOOL_VER = '${exiftool.version}'"
+      --replace-fail "EXIFTOOL_VER = @" "EXIFTOOL_VER = '${exiftool.version}'"
   '';
 
   installPhase = ''
