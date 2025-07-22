From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: remove assert on linux
Date: Tue, 22 Jul 2025 06:45:51 +0000
Message-ID: <427368.patch.ac946e166adc@nixpkgs.nixlore.dev>
In-Reply-To: <427368@nixpkgs.nixlore.dev>
References: <427368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427368/commits/ac946e166adc17842c1d6c5850fcbffd9d8095b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asserting the hostplatform for `linux` is bad, because it can't be
caught by CI. For the `linux` package itself, it doesn't make a
difference, because it also has `meta.platforms = linux` set, so this
will fail evaluation - and in a way that can nicely be caught by CI.

(cherry picked from commit 0febbb4ff90f2bf7637567214b0bbf1de43ba461)
---
 pkgs/os-specific/linux/kernel/generic.nix |  2 --
 pkgs/os-specific/linux/ply/default.nix    |  1 +
 pkgs/test/nixos-functions/default.nix     | 22 +++++++++++-----------
 3 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 6c8ae502731e..9248bea73126 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -91,8 +91,6 @@ let
     # cgit) that are needed here should be included directly in Nixpkgs as
     # files.
 
-    assert stdenv.hostPlatform.isLinux;
-
     let
       # Dirty hack to make sure that `version` & `src` have
       # `<nixpkgs/pkgs/os-specific/linux/kernel/linux-x.y.nix>` as position
diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
index 3e1dfa296706..53d3553afc0a 100644
--- a/pkgs/os-specific/linux/ply/default.nix
+++ b/pkgs/os-specific/linux/ply/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
       mic92
       mbbx6spp
     ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
index dc8e0b3ead31..4cc738cfaebe 100644
--- a/pkgs/test/nixos-functions/default.nix
+++ b/pkgs/test/nixos-functions/default.nix
@@ -21,14 +21,14 @@ let
     label = "test";
   };
 in
-pkgs.recurseIntoAttrs {
-
-  nixos-test =
-    (pkgs.nixos {
-      system.nixos = dummyVersioning;
-      boot.loader.grub.enable = false;
-      fileSystems."/".device = "/dev/null";
-      system.stateVersion = lib.trivial.release;
-    }).toplevel;
-
-}
+lib.optionalAttrs (stdenv.hostPlatform.isLinux) (
+  pkgs.recurseIntoAttrs {
+    nixos-test =
+      (pkgs.nixos {
+        system.nixos = dummyVersioning;
+        boot.loader.grub.enable = false;
+        fileSystems."/".device = "/dev/null";
+        system.stateVersion = lib.trivial.release;
+      }).toplevel;
+  }
+)
