From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher: add packages needed for sandboxing support
Date: Thu, 06 Aug 2026 06:22:36 +0000
Message-ID: <549761.patch.b45f2c42c2c5@nixpkgs.nixlore.dev>
In-Reply-To: <549761@nixpkgs.nixlore.dev>
References: <549761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549761/commits/b45f2c42c2c5179d401c71f6ea147fc481a1cdb2
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the sandboxSupport option (defaults to true on Linux) that appends
`bubblewrap` and `xdg-dbus-proxy` to runtimePrograms, allowing the user
to enable the Sandbox option for their instances

Co-authored-by: Tom Oostveen <18gatenmaker6@gmail.com>
---
 pkgs/by-name/pa/pandora-launcher/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
index a8c218d72033..951394bb3eda 100644
--- a/pkgs/by-name/pa/pandora-launcher/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher/package.nix
@@ -5,6 +5,7 @@
 {
   addDriverRunpath,
   alsa-lib,
+  bubblewrap,
   flite,
   gamemode,
   glfw3-minecraft,
@@ -31,6 +32,7 @@
   symlinkJoin,
   udev,
   vulkan-loader,
+  xdg-dbus-proxy,
   xrandr,
 
   additionalLibs ? [ ],
@@ -45,6 +47,7 @@
   ],
   msaClientID ? null,
   textToSpeechSupport ? stdenv.hostPlatform.isLinux,
+  sandboxSupport ? stdenv.hostPlatform.isLinux,
 }:
 
 assert lib.assertMsg (
@@ -55,6 +58,10 @@ assert lib.assertMsg (
   textToSpeechSupport -> stdenv.hostPlatform.isLinux
 ) "textToSpeechSupport only has an effect on Linux.";
 
+assert lib.assertMsg (
+  sandboxSupport -> stdenv.hostPlatform.isLinux
+) "sandboxSupport only has an effect on Linux.";
+
 let
   pandora-launcher' = pandora-launcher-unwrapped.override { inherit msaClientID; };
 in
@@ -106,6 +113,10 @@ symlinkJoin {
         pciutils # need lspci
         xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
       ]
+      ++ lib.optionals sandboxSupport [
+        bubblewrap
+        xdg-dbus-proxy
+      ]
       ++ additionalPrograms;
 
     in
