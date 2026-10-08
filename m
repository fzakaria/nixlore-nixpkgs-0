From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] polychromatic: fix makeWrapperArgs
Date: Thu, 08 Oct 2026 18:09:18 +0000
Message-ID: <571813.patch.278e0f03645b@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/278e0f03645bd326fc2f112053ed0104eb8d1cdf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polychromatic/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/polychromatic/package.nix b/pkgs/by-name/po/polychromatic/package.nix
index a276ef3f09c1..1e1e357205e0 100644
--- a/pkgs/by-name/po/polychromatic/package.nix
+++ b/pkgs/by-name/po/polychromatic/package.nix
@@ -68,10 +68,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dontWrapGApps = true;
   dontWrapQtApps = true;
 
-  makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-    "\${qtWrapperArgs[@]}"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      "''${qtWrapperArgs[@]}"
+    )
+  '';
 
   meta = {
     homepage = "https://polychromatic.app/";
