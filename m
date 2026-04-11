From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5-openbangla-keyboard: migrate to by-name, preserve overrides
Date: Sat, 11 Apr 2026 13:40:29 +0000
Message-ID: <508973.patch.6c2d1cec330b@nixpkgs.nixlore.dev>
In-Reply-To: <508973@nixpkgs.nixlore.dev>
References: <508973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508973/commits/6c2d1cec330b1d944a60026f84361eb056c8122c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fc/fcitx5-openbangla-keyboard/package.nix        | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  4 ----
 2 files changed, 12 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix b/pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix
new file mode 100644
index 000000000000..3d479e7a6518
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-openbangla-keyboard/package.nix
@@ -0,0 +1,12 @@
+{
+  openbangla-keyboard,
+  ...
+}@args:
+
+openbangla-keyboard.override (
+  {
+    withFcitx5Support = true;
+    withIbusSupport = false;
+  }
+  // removeAttrs args [ "openbangla-keyboard" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ede1bc817d2..6975a2323ccf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2272,10 +2272,6 @@ with pkgs;
 
   fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix { };
 
-  fcitx5-openbangla-keyboard = libsForQt5.callPackage ../applications/misc/openbangla-keyboard {
-    withFcitx5Support = true;
-  };
-
   fcitx5-gtk = callPackage ../tools/inputmethods/fcitx5/fcitx5-gtk.nix { };
 
   fcitx5-hangul = callPackage ../tools/inputmethods/fcitx5/fcitx5-hangul.nix { };
