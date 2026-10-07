From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airlock: add missing runtime QML dependencies
Date: Wed, 07 Oct 2026 09:49:01 +0000
Message-ID: <571239.patch.935469f5d515@nixpkgs.nixlore.dev>
In-Reply-To: <571239@nixpkgs.nixlore.dev>
References: <571239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571239/commits/935469f5d515de415f1605f4bf0e82b303c57721
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airlock/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airlock/package.nix b/pkgs/by-name/ai/airlock/package.nix
index 556f0e332bfd..a03d864edfdd 100644
--- a/pkgs/by-name/ai/airlock/package.nix
+++ b/pkgs/by-name/ai/airlock/package.nix
@@ -8,6 +8,7 @@
   qt6,
   quickshell,
   wlr-randr,
+  caelestia-shell,
   nix-update-script,
   testers,
 }:
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
           wlr-randr
         ]
       }
-      --prefix QML2_IMPORT_PATH : "$out/lib/qt6/qml"
+      --prefix QML2_IMPORT_PATH : "$out/lib/qt6/qml:${caelestia-shell.plugin}/${qt6.qtbase.qtQmlPrefix}:${caelestia-shell.m3shapesModule}/${qt6.qtbase.qtQmlPrefix}"
       --set CAELESTIA_GREETER_DIR "$out/etc/xdg/quickshell/astra-airlock"
     )
   '';
