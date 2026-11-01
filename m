From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: add extraPkgs, remove enableRS3
Date: Sun, 01 Nov 2026 14:41:50 +0000
Message-ID: <581786.patch.133e4148892a@nixpkgs.nixlore.dev>
In-Reply-To: <581786@nixpkgs.nixlore.dev>
References: <581786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581786/commits/133e4148892a48e76f58f72f9183497eae146eb5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RS3 client needs OpenSSL 1.1 and GTK 2. openssl_1_1 was already
removed from the RS3 environment (#531289), which left enableRS3
marked broken, and gtk2 is being removed too (#410814).

Add an extraPkgs argument for the FHS environment, as steam, lutris
and heroic have, so RS3 users can supply both libraries themselves,
e.g. from nixos-26.05, while bolt-launcher itself stays current.
Setting enableRS3 now fails with a message explaining this.

The default package is unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bo/bolt-launcher/package.nix | 26 ++++++++++++-----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index a5a6f68ad63b..d8c684da9545 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -26,8 +26,16 @@
   makeDesktopItem,
   copyDesktopItems,
   nix-update-script,
+  # Extra packages for the FHS environment, e.g. the libraries the RS3 client
+  # needs, see https://wiki.nixos.org/wiki/Bolt-launcher
+  extraPkgs ? pkgs: [ ],
   enableRS3 ? false,
 }:
+assert lib.assertMsg (!enableRS3) ''
+  bolt-launcher: `enableRS3` has been removed, as the RS3 client needs OpenSSL 1.1
+  and GTK 2, which are end of life. To use RS3, add `openssl_1_1` and `gtk2-x11`
+  from nixos-26.05 with `extraPkgs`.
+'';
 let
   cef = cef-binary.override {
     version = "141.0.7";
@@ -133,13 +141,7 @@ buildFHSEnv {
       libGL
       libnotify
     ])
-    ++ lib.optionals enableRS3 (
-      with pkgs;
-      [
-        gtk2-x11
-        # openssl_1_1
-      ]
-    );
+    ++ extraPkgs pkgs;
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications
@@ -162,7 +164,10 @@ buildFHSEnv {
     homepage = "https://codeberg.org/Adamcake/Bolt";
     changelog = "https://codeberg.org/Adamcake/Bolt/releases/tag/${bolt.version}";
     description = "Alternative launcher for RuneScape";
-    longDescription = "Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).";
+    longDescription = ''
+      Bolt Launcher supports HDOS/RuneLite. The RS3 client needs end-of-life
+      libraries (OpenSSL 1.1, GTK 2), which can be added with `extraPkgs`.
+    '';
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       nezia
@@ -171,8 +176,5 @@ buildFHSEnv {
     ];
     platforms = lib.platforms.linux;
     mainProgram = "bolt-launcher";
-  }
-  // (lib.optionalAttrs enableRS3 {
-    problems.broken.message = "OpenSSL 1.1 has been end of life since 2023 and will be removed soon.";
-  });
+  };
 }
