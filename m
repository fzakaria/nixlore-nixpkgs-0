From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xfce4-panel: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:54:34 +0000
Message-ID: <598331.patch.f5535590dff7@nixpkgs.nixlore.dev>
In-Reply-To: <598331@nixpkgs.nixlore.dev>
References: <598331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598331/commits/f5535590dff7543402af9cc7f7514c9ee6741eb2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-panel/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xf/xfce4-panel/package.nix b/pkgs/by-name/xf/xfce4-panel/package.nix
index f5bb1602e41b..3ba138e54092 100644
--- a/pkgs/by-name/xf/xfce4-panel/package.nix
+++ b/pkgs/by-name/xf/xfce4-panel/package.nix
@@ -7,6 +7,7 @@
   python3,
   xfce4-dev-tools,
   wrapGAppsHook3,
+  bashNonInteractive,
   cairo,
   xfce4-exo,
   garcon,
@@ -46,6 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Q+QV0NFM3vL92o6ApPI9qmkkmZiqyjo/Q+lRHLudtGg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     pkg-config
@@ -59,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of xfce4-popup-* scripts
     cairo
     xfce4-exo
     garcon
@@ -70,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     tzdata
     wayland
     xfconf
+  ]
+  ++ lib.optionals withIntrospection [
+    vala # For vapigen.pc and share/vala/Makefile.vapigen
   ];
 
   propagatedBuildInputs = [
