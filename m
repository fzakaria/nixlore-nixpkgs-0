From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goocanvas_{1,2,3}: fix updateScript attrPath
Date: Fri, 20 Mar 2026 14:14:00 +0000
Message-ID: <501648.patch.935ce89bdf34@nixpkgs.nixlore.dev>
In-Reply-To: <501648@nixpkgs.nixlore.dev>
References: <501648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501648/commits/935ce89bdf34faf3dd97f5b048d0fa0155efa31e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goocanvas_1/package.nix | 1 +
 pkgs/by-name/go/goocanvas_2/package.nix | 2 +-
 pkgs/by-name/go/goocanvas_3/package.nix | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goocanvas_1/package.nix b/pkgs/by-name/go/goocanvas_1/package.nix
index d51c5814adc6..de10b3d4b6a6 100644
--- a/pkgs/by-name/go/goocanvas_1/package.nix
+++ b/pkgs/by-name/go/goocanvas_1/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gnome.updateScript {
+      attrPath = "goocanvas_${lib.versions.major finalAttrs.version}";
       packageName = "goocanvas";
       versionPolicy = "odd-unstable";
       freeze = true;
diff --git a/pkgs/by-name/go/goocanvas_2/package.nix b/pkgs/by-name/go/goocanvas_2/package.nix
index eb479b581b53..0489de795780 100644
--- a/pkgs/by-name/go/goocanvas_2/package.nix
+++ b/pkgs/by-name/go/goocanvas_2/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gnome.updateScript {
-      attrPath = "goocanvas${lib.versions.major finalAttrs.version}";
+      attrPath = "goocanvas_${lib.versions.major finalAttrs.version}";
       packageName = "goocanvas";
       versionPolicy = "odd-unstable";
       freeze = true;
diff --git a/pkgs/by-name/go/goocanvas_3/package.nix b/pkgs/by-name/go/goocanvas_3/package.nix
index 4d37b3f307da..25b6797c137d 100644
--- a/pkgs/by-name/go/goocanvas_3/package.nix
+++ b/pkgs/by-name/go/goocanvas_3/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gnome.updateScript {
-      attrPath = "${finalAttrs.pname}${lib.versions.major finalAttrs.version}";
+      attrPath = "${finalAttrs.pname}_${lib.versions.major finalAttrs.version}";
       packageName = finalAttrs.pname;
       versionPolicy = "odd-unstable";
     };
