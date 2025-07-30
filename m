From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pantheon.granite7: Backport Gtk.init fix
Date: Wed, 30 Jul 2025 13:53:26 +0000
Message-ID: <429611.patch.48c857b95eda@nixpkgs.nixlore.dev>
In-Reply-To: <429611@nixpkgs.nixlore.dev>
References: <429611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429611/commits/48c857b95edae1be1fe923edc51534790f7bb7ff
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://gitlab.gnome.org/GNOME/gnome-initial-setup/-/issues/223.
---
 pkgs/desktops/pantheon/libraries/granite/7/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/pantheon/libraries/granite/7/default.nix b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
index a099d23c771d..46cc6820853b 100644
--- a/pkgs/desktops/pantheon/libraries/granite/7/default.nix
+++ b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   meson,
   ninja,
@@ -33,6 +34,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-bv2rOq16xg9lCWfcLzAFN4LjBTJBxPhXvEJzutkdYzs=";
   };
 
+  patches = [
+    # Init: Avoid crash with Gtk >= 4.17
+    # https://github.com/elementary/granite/pull/893
+    (fetchpatch {
+      url = "https://github.com/elementary/granite/commit/60cb8c4119b579592e6c7f3b1476e4d729f58699.patch";
+      hash = "sha256-6NB/Tu3mdmiBd77SOi4twdY/HidyhMn7mNN+54iFLIc=";
+    })
+  ];
+
   nativeBuildInputs = [
     gettext
     gobject-introspection
