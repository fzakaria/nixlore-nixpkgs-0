From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-{settings-daemon,shell,control-center}: fix duplicated sinks
Date: Thu, 05 Feb 2026 07:52:12 +0000
Message-ID: <487154.patch.1dee87202dbe@nixpkgs.nixlore.dev>
In-Reply-To: <487154@nixpkgs.nixlore.dev>
References: <487154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487154/commits/1dee87202dbe3691385e0aaae331184f8f1075ec
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry-picks a commit to fix libgnome-volume-control#39.
---
 pkgs/by-name/gn/gnome-control-center/package.nix  | 10 ++++++++++
 pkgs/by-name/gn/gnome-settings-daemon/package.nix |  9 +++++++++
 pkgs/by-name/gn/gnome-shell/package.nix           |  9 +++++++++
 3 files changed, 28 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 2d84429ee513..e76f7ea14188 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   replaceVars,
+  fetchpatch,
   accountsservice,
   adwaita-icon-theme,
   blueprint-compiler,
@@ -89,6 +90,15 @@ stdenv.mkDerivation (finalAttrs: {
       inherit glibc tzdata shadow;
       inherit cups networkmanagerapplet;
     })
+
+    # fix https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/issues/39
+    (fetchpatch {
+      name = "fix-duplicated-virtual-sinks.patch";
+      url = "https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/commit/3e68238ed7c9d3f26f8bfaf03780f79ce7c7043e.patch";
+      hash = "sha256-miOtI0Y/dUCLtTU5Wckp34k1JEJ87wyoDWAt8Cc1BOI=";
+      stripLen = 1;
+      extraPrefix = "subprojects/gvc/";
+    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
index d7930ca5a4c0..d6458bdcbe1a 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
@@ -66,6 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
       stripLen = 1;
       extraPrefix = "subprojects/gvc/";
     })
+
+    # fix https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/issues/39
+    (fetchpatch {
+      name = "fix-duplicated-virtual-sinks.patch";
+      url = "https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/commit/3e68238ed7c9d3f26f8bfaf03780f79ce7c7043e.patch";
+      hash = "sha256-miOtI0Y/dUCLtTU5Wckp34k1JEJ87wyoDWAt8Cc1BOI=";
+      stripLen = 1;
+      extraPrefix = "subprojects/gvc/";
+    })
   ];
 
   depsBuildBuild = [
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 3ffad3a901a7..bb45efa6a830 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -120,6 +120,15 @@ stdenv.mkDerivation (finalAttrs: {
       stripLen = 1;
       extraPrefix = "subprojects/gvc/";
     })
+
+    # fix https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/issues/39
+    (fetchpatch {
+      name = "fix-duplicated-virtual-sinks.patch";
+      url = "https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/commit/3e68238ed7c9d3f26f8bfaf03780f79ce7c7043e.patch";
+      hash = "sha256-miOtI0Y/dUCLtTU5Wckp34k1JEJ87wyoDWAt8Cc1BOI=";
+      stripLen = 1;
+      extraPrefix = "subprojects/gvc/";
+    })
   ];
 
   nativeBuildInputs = [
