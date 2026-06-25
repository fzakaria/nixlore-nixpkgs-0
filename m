From: "Leonardo" <noreply@leoflo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfconf: 4.20.0 -> 4.21.2
Date: Thu, 25 Jun 2026 09:26:35 +0000
Message-ID: <535207.patch.1b296638baa9@nixpkgs.nixlore.dev>
In-Reply-To: <535207@nixpkgs.nixlore.dev>
References: <535207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535207/commits/1b296638baa9b28b5863d84929987d023180f7e7
X-GitHub-Login: le0flo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfconf/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xf/xfconf/package.nix b/pkgs/by-name/xf/xfconf/package.nix
index f615ff2f9ab1..5d6c04a05868 100644
--- a/pkgs/by-name/xf/xfconf/package.nix
+++ b/pkgs/by-name/xf/xfconf/package.nix
@@ -7,7 +7,9 @@
   perl,
   pkg-config,
   vala,
-  xfce4-dev-tools,
+  meson,
+  ninja,
+  python3,
   wrapGAppsNoGuiHook,
   libxfce4util,
   glib,
@@ -20,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfconf";
-  version = "4.20.0";
+  version = "4.21.2";
 
   outputs = [
     "out"
@@ -32,14 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xfce";
     repo = "xfconf";
     tag = "xfconf-${finalAttrs.version}";
-    hash = "sha256-U+Sk7ubBr1ZD1GLQXlxrx0NQdhV/WpVBbnLcc94Tjcw=";
+    hash = "sha256-2WB392mViHRbi9FclnU1A+AW+iPGSpdWZVU9oBOvqlg=";
   };
 
   nativeBuildInputs = [
     gettext
     perl
     pkg-config
-    xfce4-dev-tools
+    meson
+    ninja
+    python3
     wrapGAppsNoGuiHook
   ]
   ++ lib.optionals withIntrospection [
@@ -51,9 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ glib ];
 
-  configureFlags = [ "--enable-maintainer-mode" ];
   enableParallelBuilding = true;
 
+  postPatch = ''
+    patchShebangs xdt-gen-visibility
+  '';
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "xfconf-";
     odd-unstable = true;
