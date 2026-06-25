From: "Leonardo" <noreply@leoflo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfce4ui: 4.20.2 -> 4.21.8
Date: Thu, 25 Jun 2026 09:46:58 +0000
Message-ID: <535218.patch.37ee7a181c36@nixpkgs.nixlore.dev>
In-Reply-To: <535218@nixpkgs.nixlore.dev>
References: <535218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535218/commits/37ee7a181c36fb38c3efc3278f95c8816d17c347
X-GitHub-Login: le0flo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxfce4ui/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libxfce4ui/package.nix b/pkgs/by-name/li/libxfce4ui/package.nix
index 0a580612e1a0..63ca00af9040 100644
--- a/pkgs/by-name/li/libxfce4ui/package.nix
+++ b/pkgs/by-name/li/libxfce4ui/package.nix
@@ -5,7 +5,9 @@
   gettext,
   perl,
   pkg-config,
-  xfce4-dev-tools,
+  meson,
+  ninja,
+  python3,
   wrapGAppsHook3,
   libice,
   libsm,
@@ -27,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxfce4ui";
-  version = "4.20.2";
+  version = "4.21.8";
 
   outputs = [
     "out"
@@ -39,14 +41,16 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xfce";
     repo = "libxfce4ui";
     tag = "libxfce4ui-${finalAttrs.version}";
-    hash = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
+    hash = "sha256-nyzqV0nSQzNqTC48mN/0DeyQ9BD0dg9LcOhchYW2c+A=";
   };
 
   nativeBuildInputs = [
     gettext
     perl
     pkg-config
-    xfce4-dev-tools
+    meson
+    ninja
+    python3
     wrapGAppsHook3
   ]
   ++ lib.optionals withIntrospection [
@@ -69,13 +73,16 @@ stdenv.mkDerivation (finalAttrs: {
     libxfce4util
   ];
 
-  configureFlags = [
-    "--enable-maintainer-mode"
-    "--with-vendor-info=NixOS"
+  mesonFlags = [
+    (lib.mesonOption "vendor-info" "NixOS")
   ];
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+    patchShebangs xdt-gen-visibility
+  '';
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "libxfce4ui-";
     odd-unstable = true;
