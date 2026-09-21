From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-launcher: revert adding sandbox support
Date: Mon, 21 Sep 2026 17:31:52 +0000
Message-ID: <565612.patch.b730bdb4a8ed@nixpkgs.nixlore.dev>
In-Reply-To: <565612@nixpkgs.nixlore.dev>
References: <565612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565612/commits/b730bdb4a8ed1376e6ebcfd23c42cd620da896b8
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes sandbox support again, since the bwrap environment is unable to
access the `java` executable from the nix store.
---
 pkgs/by-name/pa/pandora-launcher/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
index a2145bc4e73b..2ba1c778a52b 100644
--- a/pkgs/by-name/pa/pandora-launcher/package.nix
+++ b/pkgs/by-name/pa/pandora-launcher/package.nix
@@ -47,7 +47,6 @@
   ],
   msaClientID ? null,
   textToSpeechSupport ? stdenv.hostPlatform.isLinux,
-  sandboxSupport ? stdenv.hostPlatform.isLinux,
 }:
 
 assert lib.assertMsg (
@@ -58,10 +57,6 @@ assert lib.assertMsg (
   textToSpeechSupport -> stdenv.hostPlatform.isLinux
 ) "textToSpeechSupport only has an effect on Linux.";
 
-assert lib.assertMsg (
-  sandboxSupport -> stdenv.hostPlatform.isLinux
-) "sandboxSupport only has an effect on Linux.";
-
 let
   pandora-launcher' = pandora-launcher-unwrapped.override { inherit msaClientID; };
 in
@@ -113,10 +108,6 @@ symlinkJoin {
         pciutils # need lspci
         xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
       ]
-      ++ lib.optionals sandboxSupport [
-        bubblewrap
-        xdg-dbus-proxy
-      ]
       ++ additionalPrograms;
 
     in
