From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xpraWithNvenc: remove `cudatoolkit`
Date: Mon, 28 Sep 2026 14:41:12 +0000
Message-ID: <567893.patch.f826e9e64469@nixpkgs.nixlore.dev>
In-Reply-To: <567893@nixpkgs.nixlore.dev>
References: <567893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567893/commits/f826e9e644693d5bb87dd5307d9ec0e7182a65c5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xp/xpra/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index a90fe6189905..754773fbeb1f 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -59,6 +59,7 @@
   withHtml ? true,
   xpra-html5,
   udevCheckHook,
+  versionCheckHook,
 }:
 
 let
@@ -101,15 +102,16 @@ let
     stdenv = if withNvenc then cudaPackages.backendStdenv else stdenv;
   };
 in
-effectiveBuildPythonApplication rec {
+effectiveBuildPythonApplication (finalAttrs: {
   pname = "xpra";
   version = "6.5.4";
-  format = "setuptools";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TXqnheJjq3WZZffbEPjS5/u/02OlJkDJ9IqyCabYr1E=";
   };
 
@@ -138,9 +140,10 @@ effectiveBuildPythonApplication rec {
     pkg-config
     wrapGAppsHook3
     pandoc
+    python3.pkgs.setuptools
     udevCheckHook
   ]
-  ++ lib.optionals withNvenc [ cudaPackages.cudatoolkit ];
+  ++ lib.optionals withNvenc [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
     libx11
@@ -282,10 +285,10 @@ effectiveBuildPythonApplication rec {
     ln -s ${xpra-html5}/share/xpra/www $out/share/xpra/www;
   '';
 
-  # doCheck = false;
-
   enableParallelBuilding = true;
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   passthru = {
     inherit xf86videodummy;
     updateScript = nix-update-script { };
@@ -294,7 +297,7 @@ effectiveBuildPythonApplication rec {
   meta = {
     homepage = "https://github.com/Xpra-org/xpra";
     description = "Persistent remote applications for X";
-    changelog = "https://github.com/Xpra-org/xpra/releases/tag/v${version}";
+    changelog = "https://github.com/Xpra-org/xpra/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
@@ -302,4 +305,4 @@ effectiveBuildPythonApplication rec {
       mvnetbiz
     ];
   };
-}
+})
