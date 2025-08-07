From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnubik: init at 2.4.3
Date: Thu, 07 Aug 2025 08:14:25 +0000
Message-ID: <431684.patch.f9983116dd57@nixpkgs.nixlore.dev>
In-Reply-To: <431684@nixpkgs.nixlore.dev>
References: <431684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431684/commits/f9983116dd574bcae5a49727540aef36f402c944
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnubik/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnubik/package.nix

diff --git a/pkgs/by-name/gn/gnubik/package.nix b/pkgs/by-name/gn/gnubik/package.nix
new file mode 100644
index 000000000000..d801e17aaa5a
--- /dev/null
+++ b/pkgs/by-name/gn/gnubik/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  guile_2_0,
+  gettext,
+  gtk2-x11,
+  libGL,
+  libGLU,
+  gtk2,
+  gnome2,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnubik";
+  version = "2.4.3";
+
+  src = fetchurl {
+    url = "https://ftp.gnu.org/gnu/gnubik/gnubik-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Kz7Tb7W6nuyA/Yb5Tqu+hmUG9P4ZSKnXSA8iXIlIju4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    guile_2_0
+    gettext
+    gtk2-x11
+  ];
+
+  buildInputs = [
+    libGL
+    libGLU
+    guile_2_0
+    gtk2
+    gnome2.gtkglext
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "3D Rubik's cube game";
+    longDescription = ''
+      The Gnubik program is an interactive, graphical, single player
+      puzzle. Yes, this is another implementation of the classic game
+      like that invented by Erno Rubik. You have to manipulate the
+      cube using the mouse. When each face shows only one colour, the
+      game is solved.
+
+      Gnubik is written in C and Guile. The latter allows you to
+      extend the program using the Scheme language — a simple
+      programming tool which even novice computer users can use. For
+      example, you can use Scheme to write your own automated solving
+      routines or to create patterns.
+    '';
+    homepage = "https://www.gnu.org/software/gnubik";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "gnubik";
+    platforms = lib.platforms.all;
+  };
+})
