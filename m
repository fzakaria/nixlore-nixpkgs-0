From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: fix build on darwin
Date: Sun, 29 Nov 2026 09:41:02 +0000
Message-ID: <594962.patch.8b633fff1a93@nixpkgs.nixlore.dev>
In-Reply-To: <594962@nixpkgs.nixlore.dev>
References: <594962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594962/commits/8b633fff1a933a2569207fa92af582f6a82e3f80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e69503ddc43e70cf7c4f6e851305d61c97427cc7)
---
 .../re/remmina/darwin-no-gdk-wayland-display.patch | 14 ++++++++++++++
 pkgs/by-name/re/remmina/package.nix                |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/re/remmina/darwin-no-gdk-wayland-display.patch

diff --git a/pkgs/by-name/re/remmina/darwin-no-gdk-wayland-display.patch b/pkgs/by-name/re/remmina/darwin-no-gdk-wayland-display.patch
new file mode 100644
index 000000000000..924d6f4a18dd
--- /dev/null
+++ b/pkgs/by-name/re/remmina/darwin-no-gdk-wayland-display.patch
@@ -0,0 +1,14 @@
+--- a/src/rcw.c
++++ b/src/rcw.c
+@@ -85,7 +85,11 @@
+ 
+ #define MOTION_TIME 100
+ 
++#ifdef GDK_WINDOWING_WAYLAND
+ #define IS_WAYLAND(widget) (GDK_IS_WAYLAND_DISPLAY(gtk_widget_get_display(GTK_WIDGET(widget))))
++#else
++#define IS_WAYLAND(widget) (FALSE)
++#endif
+ 
+ /* default timeout used to hide the floating toolbar when switching profile */
+ #define TB_HIDE_TIME_TIME 1500
diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index f4162c7fd3d9..1ea806ff6d53 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3YSgr2yXKK2USsMXFshKmeVPdJLW9xXlaXPajZltM8Q=";
   };
 
+  patches = [
+    ./darwin-no-gdk-wayland-display.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
