From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] fixup! jupyterlite-app: init at 0.8.8
Date: Sat, 05 Dec 2026 10:01:02 +0000
Message-ID: <597870.patch.38a7d60fc292@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/38a7d60fc29274963df42e80cdb33fd20306af7d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jupyterlite-app/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ju/jupyterlite-app/package.nix b/pkgs/by-name/ju/jupyterlite-app/package.nix
index 3946a57bd8a1..6f0a0a859bd9 100644
--- a/pkgs/by-name/ju/jupyterlite-app/package.nix
+++ b/pkgs/by-name/ju/jupyterlite-app/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   yarn-berry_3,
   nodejs,
@@ -48,4 +49,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     runHook postInstall
   '';
+
+  meta = {
+    description = "Prebuilt static assets for JupyterLite";
+    homepage = "https://github.com/jupyterlite/jupyterlite";
+    changelog = "https://github.com/jupyterlite/jupyterlite/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    teams = with lib.teams; [
+      ngi
+      jupyter
+    ];
+    platforms = nodejs.meta.platforms;
+  };
 })
