From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: add gapps wrapper
Date: Sat, 23 May 2026 19:40:16 +0000
Message-ID: <523450.patch.3bd8e1683294@nixpkgs.nixlore.dev>
In-Reply-To: <523450@nixpkgs.nixlore.dev>
References: <523450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523450/commits/3bd8e1683294c0179cc6bc5ae00b37287578e34c
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #509315. The gappsWrapperArgsHook has to be invoked
explicitly as it is normally invoked in preFixupPhase, which is not
present in symlinkJoin.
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
