From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] music-assistant.pythonPackages.music-assistant-frontend: fix missing fonts
Date: Wed, 30 Sep 2026 16:36:47 +0000
Message-ID: <568727.patch.03c2bebf2a90@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/03c2bebf2a90b7cfe365fb3d9d494f317ffe1386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/frontend.nix | 26 ++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index e9903082d9c9..95d76a05fd28 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -8,6 +8,7 @@
   pnpm_11,
   pnpmConfigHook,
   pyprojectVersionPatchHook,
+  roboto,
   setuptools,
 }:
 
@@ -39,6 +40,31 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  postPatch = ''
+    # The fonts cannot be downloaded in the sandbox, so we must provide them
+    substituteInPlace vite.config.ts \
+      --replace-fail 'import webfontDownload from "vite-plugin-webfont-dl";' "" \
+      --replace-fail 'webfontDownload([
+          "https://fonts.googleapis.com/css?family=Roboto:100,300,400,500,700,900&display=swap",
+        ]),' ""
+
+    mkdir -p src/styles/fonts
+    for font in Thin:100 Light:300 Regular:400 Medium:500 Bold:700 Black:900; do
+      name="''${font%:*}"
+      weight="''${font#*:}"
+      cp ${roboto}/share/fonts/truetype/Roboto-$name.ttf src/styles/fonts/
+      cat >> src/styles/style.css <<EOF
+    @font-face {
+      font-family: "Roboto";
+      font-style: normal;
+      font-weight: $weight;
+      font-display: swap;
+      src: url("./fonts/Roboto-$name.ttf") format("truetype");
+    }
+    EOF
+    done
+  '';
+
   preBuild = ''
     pnpm build
   '';
