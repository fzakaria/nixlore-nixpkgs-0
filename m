From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zxtune: unbreak for gcc16
Date: Sat, 03 Oct 2026 21:11:27 +0000
Message-ID: <569966.patch.f673d37bd45d@nixpkgs.nixlore.dev>
In-Reply-To: <569966@nixpkgs.nixlore.dev>
References: <569966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569966/commits/f673d37bd45d271bc5fde5ead2eca80d5dfd290e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/347457913
---
 pkgs/by-name/zx/zxtune/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxtune/package.nix b/pkgs/by-name/zx/zxtune/package.nix
index fe9d2bfcb86a..aadf3e7b7541 100644
--- a/pkgs/by-name/zx/zxtune/package.nix
+++ b/pkgs/by-name/zx/zxtune/package.nix
@@ -98,10 +98,21 @@ stdenv.mkDerivation rec {
     ./disable_updates.patch
   ];
 
-  # Fix use of old OpenAL header path
   postPatch = ''
+    # Fix use of old OpenAL header path
     substituteInPlace src/sound/backends/gates/openal_api.h \
-      --replace "#include <OpenAL/" "#include <AL/"
+      --replace-fail \
+        "#include <OpenAL/" \
+        "#include <AL/"
+    # Fix build for gcc16 - https://hydra.nixos.org/build/347457913
+    substituteInPlace src/strings/encoding.h \
+     --replace-fail \
+       '#include "string_view.h"' \
+       $'#include "string_view.h"\n#include <cstdint>'
+    substituteInPlace src/strings/conversion.h \
+     --replace-fail \
+       '#include <charconv>' \
+       $'#include <charconv>\n#include <cstdint>'
   '';
 
   buildPhase =
