From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-12-09 -> 0-unstable-2025-12-11
Date: Thu, 11 Dec 2025 10:10:45 +0000
Message-ID: <469854.patch.77bfd8a01906@nixpkgs.nixlore.dev>
In-Reply-To: <469854@nixpkgs.nixlore.dev>
References: <469854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469854/commits/77bfd8a01906ea796c18b97224347a9660dbd74b
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `postFetch` since directory normalization on case-sensitive filesystems has been addressed upstream. See https://github.com/sst/models.dev/pull/485 for details.
---
 pkgs/by-name/mo/models-dev/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 7140d0d231af..a02fe56f487e 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,17 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2025-12-09";
+  version = "0-unstable-2025-12-11";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "597350692c84a6c32f86fde05e310566a417099e";
-    hash = "sha256-m3tegpyPT5yX6IqgJG9+YpmyQ7rBd9H+USS3YDLizsM=";
-    postFetch = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
-      # NOTE: Normalize case-sensitive directory names that cause issues on case-insensitive filesystems
-      cp -r "$out/providers/poe/models/openai"/* "$out/providers/poe/models/openAi/"
-      rm -rf "$out/providers/poe/models/openai"
-    '';
+    rev = "0c66fc84a2deb49500b9bb67e37d87428f544119";
+    hash = "sha256-HAGUVpdW0gLXCo3jCU7pnjvh1cTp8xnU59MXgCwQkGs=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
