From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] passes: add `pythonEnv` to `buildInputs`
Date: Tue, 18 Nov 2025 17:14:36 +0000
Message-ID: <462943.patch.b70cdee6640c@nixpkgs.nixlore.dev>
In-Reply-To: <462943@nixpkgs.nixlore.dev>
References: <462943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462943/commits/b70cdee6640ce9d8fd9b13ebeb8946d30cb0f68a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is needed for both building and runtime
---
 pkgs/by-name/pa/passes/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
index 60fda3dff640..6fff0c689259 100644
--- a/pkgs/by-name/pa/passes/package.nix
+++ b/pkgs/by-name/pa/passes/package.nix
@@ -15,7 +15,9 @@
   wrapGAppsHook4,
   libzint,
 }:
-
+let
+  pythonEnv = python3.withPackages (pp: [ pp.pygobject3 ]);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "passes";
   version = "0.10";
@@ -42,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    (python3.withPackages (pp: [ pp.pygobject3 ]))
+    pythonEnv
     wrapGAppsHook4
   ];
 
@@ -50,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     libzint
+    pythonEnv
   ];
 
   meta = with lib; {
