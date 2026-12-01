From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] openmw: install darwin app bundles to Applications and add bin wrappers
Date: Tue, 01 Dec 2026 19:14:38 +0000
Message-ID: <596225.patch.953d5745c762@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/953d5745c76290f1dcbdc03431331506e4e0c09d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openmw/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index 62450e95ef88..b29314e6c95d 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -15,6 +15,7 @@
   lua5_2_compat,
   luajit,
   lz4,
+  makeWrapper,
   mygui,
   openal,
   openscenegraph,
@@ -113,7 +114,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (with qt6Packages; [
     wrapQtAppsHook
-  ]);
+  ])
+  ++ lib.optionals isDarwin [ makeWrapper ];
 
   # If not set, OSG plugin .so files become shell scripts on Darwin.
   dontWrapQtApps = isDarwin;
@@ -148,6 +150,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "OPENMW_OSX_DEPLOYMENT" isDarwin)
   ];
 
+  postInstall = lib.optionalString isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    mv $out/OpenMW.app $out/OpenMW-CS.app $out/Applications/
+    for exe in $out/Applications/OpenMW.app/Contents/MacOS/*; do
+      makeWrapper "$exe" "$out/bin/$(basename "$exe")"
+    done
+    makeWrapper $out/Applications/OpenMW-CS.app/Contents/MacOS/OpenMW-CS $out/bin/openmw-cs
+  '';
+
   env.LANG = "C.UTF-8";
 
   passthru.updateScript = nix-update-script {
