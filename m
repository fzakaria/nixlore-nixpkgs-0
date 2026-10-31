From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openttd: make in-game manuals available
Date: Sat, 31 Oct 2026 03:58:21 +0000
Message-ID: <581254.patch.74d5920e9ea6@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254/commits/74d5920e9ea683d43f94970103942ae6d9dfe52f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 8884eba9b598..327c34117c70 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -124,16 +124,18 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  postInstall =
-    lib.optionalString withOpenGFX ''
-      cp -r ${openttd-opengfx}/* $out/share/games/openttd/baseset
-    ''
-    + lib.optionalString withOpenSFX ''
-      cp ${openttd-opensfx}/*.tar $out/share/games/openttd/baseset
-    ''
-    + lib.optionalString withOpenMSX ''
-      cp -r ${openttd-openmsx}/* $out/share/games/openttd/baseset
-    '';
+  postInstall = ''
+    ln -s $out/share/doc/${finalAttrs.pname}/* $out/share/games/openttd
+  ''
+  + lib.optionalString withOpenGFX ''
+    cp -r ${openttd-opengfx}/* $out/share/games/openttd/baseset
+  ''
+  + lib.optionalString withOpenSFX ''
+    cp ${openttd-opensfx}/*.tar $out/share/games/openttd/baseset
+  ''
+  + lib.optionalString withOpenMSX ''
+    cp -r ${openttd-openmsx}/* $out/share/games/openttd/baseset
+  '';
 
   passthru.updateScript = _experimental-update-script-combinators.sequence (
     map
