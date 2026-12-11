From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] enlightenment.terminology: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:53:53 +0000
Message-ID: <600717.patch.9384da59c58d@nixpkgs.nixlore.dev>
In-Reply-To: <600717@nixpkgs.nixlore.dev>
References: <600717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600717/commits/9384da59c58d63e5d8c6a11ad78fb41807cc9ba9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/terminology/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/enlightenment/terminology/default.nix b/pkgs/desktops/enlightenment/terminology/default.nix
index 6ec1593517c0..79d3a9d5e9c2 100644
--- a/pkgs/desktops/enlightenment/terminology/default.nix
+++ b/pkgs/desktops/enlightenment/terminology/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gettext,
   meson,
   ninja,
   pkg-config,
@@ -20,7 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-81QFcFGwXP+2meM4NqETXbHU7Yv5VPm1fcDpO8MHUU0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
