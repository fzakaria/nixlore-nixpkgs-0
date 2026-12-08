From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-umbriel: 0-unstable-2026-12-06 -> 1.0.0
Date: Tue, 08 Dec 2026 15:51:24 +0000
Message-ID: <599397.patch.79125298e69c@nixpkgs.nixlore.dev>
In-Reply-To: <599397@nixpkgs.nixlore.dev>
References: <599397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599397/commits/79125298e69cbbc099f612efee1d3b564979c44b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First release alongside umbriel itself, no major changelog
---
 .../xd/xdg-desktop-portal-umbriel/package.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
index eaee11579cdf..5c42bb401a0e 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
@@ -27,11 +27,11 @@
   libei,
   dbus,
   autoAddDriverRunpath,
-  unstableGitUpdater,
+  nix-update-script,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-umbriel";
-  version = "0-unstable-2026-12-06";
+  version = "1.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -39,9 +39,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "xdg-desktop-portal-umbriel";
-    # No tagged releases yet
-    rev = "62bb04560bd8a073049259c130533ac8d3126607";
-    hash = "sha256-sQZr6xZa+NdxJfNYOTesTMFHvRc9jOhpgCb3Ks0GfpE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j74BuybejIxsnURWtjN0Ja6hZTaa3dRNfVlPfgvVl0g=";
   };
 
   nativeBuildInputs = [
@@ -79,9 +78,10 @@ stdenv.mkDerivation {
   checkInputs = [ libei ];
   nativeCheckInputs = [ dbus ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/noctalia-dev/xdg-desktop-portal-umbriel/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/noctalia-dev/xdg-desktop-portal-umbriel";
     description = "xdg-desktop-portal backend for the Umbriel compositor";
     license = lib.licenses.mit;
@@ -91,4 +91,4 @@ stdenv.mkDerivation {
       samiser
     ];
   };
-}
+})
