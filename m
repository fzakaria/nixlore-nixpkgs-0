From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: add gapps wrapper
Date: Tue, 09 Jun 2026 00:34:54 +0000
Message-ID: <529716.patch.7696dc92432c@nixpkgs.nixlore.dev>
In-Reply-To: <529716@nixpkgs.nixlore.dev>
References: <529716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529716/commits/7696dc92432c67dfe9541af11a773be4ed2a5f90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #509315. The gappsWrapperArgsHook has to be invoked
explicitly as it is normally invoked in preFixupPhase, which is not
present in symlinkJoin.

(cherry picked from commit 3bd8e1683294c0179cc6bc5ae00b37287578e34c)
---
 pkgs/by-name/kr/krita/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/krita/package.nix b/pkgs/by-name/kr/krita/package.nix
index 6dc47408d0b4..67f9e84d29f7 100644
--- a/pkgs/by-name/kr/krita/package.nix
+++ b/pkgs/by-name/kr/krita/package.nix
@@ -6,20 +6,26 @@
     krita-plugin-gmic
   ],
   krita-unwrapped,
+  wrapGAppsHook3,
 }:
 symlinkJoin {
   pname = "krita";
   inherit (krita-unwrapped)
     version
     buildInputs
-    nativeBuildInputs
     meta
     ;
 
+  nativeBuildInputs = krita-unwrapped.nativeBuildInputs ++ [
+    wrapGAppsHook3
+  ];
+
   paths = [ krita-unwrapped ] ++ binaryPlugins;
 
   postBuild = ''
+    gappsWrapperArgsHook
     wrapQtApp "$out/bin/krita" \
+      "''${gappsWrapperArgs[@]}" \
       --prefix PYTHONPATH : "$PYTHONPATH" \
       --set KRITA_PLUGIN_PATH "$out/lib/kritaplugins"
   '';
