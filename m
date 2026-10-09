From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phoc: 0.54.0 -> 0.59.0
Date: Fri, 09 Oct 2026 23:12:13 +0000
Message-ID: <572284.patch.b50ba1d8c6c6@nixpkgs.nixlore.dev>
In-Reply-To: <572284@nixpkgs.nixlore.dev>
References: <572284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572284/commits/b50ba1d8c6c6f66320e6c28cb493d169e9d541cb
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phoc/package.nix | 35 ++++++++++++++------------------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index a2b75c128f72..ec5f718b40e8 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  stdenvNoCC,
   fetchFromGitLab,
   callPackage,
   meson,
@@ -20,7 +19,7 @@
   wayland,
   libdrm,
   libxkbcommon,
-  wlroots_0_19,
+  wlroots_0_20,
   libxcb-wm,
   nix-update-script,
   nixosTests,
@@ -36,13 +35,11 @@ let
     repo = "gvdb";
     rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
     hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "phoc";
-  version = "0.54.0";
+  version = "0.59.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -50,9 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Phosh";
     repo = "phoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P81D3gCC4Q1JQPUlAtLbMZdlVOPpJJ1/rLX7zijFcc0=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    hash = "sha256-yqoGrkkHNBwUwtq29h5zQiIK4puj3B6Wmxvi/vqWOY4=";
   };
 
   nativeBuildInputs = [
@@ -87,18 +82,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [ "-Dembed-wlroots=disabled" ];
 
-  # Patch wlroots to remove a check which crashes Phosh.
-  # This patch can be found within the phoc source tree.
-  wlroots = wlroots_0_19.overrideAttrs (old: {
-    patches = (old.patches or [ ]) ++ [
-      (stdenvNoCC.mkDerivation {
-        name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
-        inherit (finalAttrs) src;
-        preferLocalBuild = true;
-        allowSubstitutes = false;
-        installPhase = "cp subprojects/packagefiles/wlroots/$name $out";
-      })
-    ];
+  # Phoc needs its own wlroots patches (text-input-v3 version 2, layer-shell revert).
+  # Keep in sync with diff_files in subprojects/wlroots.wrap.
+  wlroots = wlroots_0_20.overrideAttrs (old: {
+    patches =
+      (old.patches or [ ])
+      ++ map (p: "${finalAttrs.src}/subprojects/packagefiles/wlroots/${p}") [
+        "text-input-v2/0001-text-input-v3-Introduce-version.patch"
+        "text-input-v2/0002-text-input-Add-version-2-events.patch"
+        "text-input-v2/0003-text-input-v3-Add-version-2-requests.patch"
+        "text-input-v2/0004-text-input-v3-Bump-protocol-version-to-2.patch"
+        "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch"
+      ];
   });
 
   passthru = {
