From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adwaita-icon-theme: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 07:57:44 +0000
Message-ID: <597393.patch.d8d13c70a895@nixpkgs.nixlore.dev>
In-Reply-To: <597393@nixpkgs.nixlore.dev>
References: <597393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597393/commits/d8d13c70a895e689e8f5a81197d800517a9b84f5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adwaita-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ad/adwaita-icon-theme/package.nix b/pkgs/by-name/ad/adwaita-icon-theme/package.nix
index 77a7bf3c1414..2d127bac780a 100644
--- a/pkgs/by-name/ad/adwaita-icon-theme/package.nix
+++ b/pkgs/by-name/ad/adwaita-icon-theme/package.nix
@@ -21,11 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ulYc88ljBaRxefpWBYVq1pXJI46gf3CTrr2bqAxOMjs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
   ];
 
   buildInputs = [
