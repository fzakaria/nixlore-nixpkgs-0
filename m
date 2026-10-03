From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-desktop: fix canvas 3.1.0 GCC 15+ build failure
Date: Sat, 03 Oct 2026 12:05:28 +0000
Message-ID: <569777.patch.230cb0e018ae@nixpkgs.nixlore.dev>
In-Reply-To: <569777@nixpkgs.nixlore.dev>
References: <569777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569777/commits/230cb0e018ae9b6086b86e66e3d524153f8cd84f
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 14aeaf744bc5..0632b917c0c5 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -108,6 +108,18 @@ buildNpmPackage {
       --replace-fail '["Assets.car", "icon.icns"]' '["icon.icns"]'
   '';
 
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  # canvas 3.1.0 omits `#include <cstdint>`, which GCC 15+ requires
+  # This can be removed when filen updates it's deep dendence on canvas >= 3.2.1
+  preBuild = ''
+    substituteInPlace node_modules/canvas/src/CharData.h \
+      --replace-fail '#pragma once' '#pragma once
+    #include <cstdint>'
+
+    npm rebuild
+  '';
+
   buildPhase = ''
     runHook preBuild
 
