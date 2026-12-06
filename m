From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lxqt.libfm-qt: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:57:36 +0000
Message-ID: <598332.patch.140335703e5c@nixpkgs.nixlore.dev>
In-Reply-To: <598332@nixpkgs.nixlore.dev>
References: <598332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598332/commits/140335703e5c8c7129c831e42fe3ec4e2ba76696
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/libfm-qt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 33a74a89bdc1..2ce0936a8f3f 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -11,6 +11,7 @@
   lxqt-build-tools,
   lxqt-menu-data,
   pkg-config,
+  qtbase,
   qttools,
   wrapQtAppsHook,
   gitUpdater,
@@ -27,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mKn70TQt8/P94EVcHsLBansb0wQqWd4fIyDtI+STCpQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -42,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpthread-stubs
     libxcb
     lxqt-menu-data
+    qtbase
   ];
 
   passthru.updateScript = gitUpdater { };
