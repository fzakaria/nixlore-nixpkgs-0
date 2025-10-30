From: "John Henry Galino" <github@jhgalino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox: add argument to remove the /nix mount
Date: Thu, 30 Oct 2025 13:12:12 +0000
Message-ID: <456988.patch.865eaa8d5278@nixpkgs.nixlore.dev>
In-Reply-To: <456988@nixpkgs.nixlore.dev>
References: <456988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456988/commits/865eaa8d5278372fdad31ee7dffdbb3b487d7e10
X-GitHub-Login: jhgalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing a separate Nix in a distrobox is impossible currently
in NixOS because the distrobox package mounts the host's /nix
directory as the container's /nix by default. This change lets
users choose if they want to have their /nix mounted by default
or not.
---
 pkgs/by-name/di/distrobox/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/distrobox/package.nix b/pkgs/by-name/di/distrobox/package.nix
index 8946a7355b9c..1fff55cb26cb 100644
--- a/pkgs/by-name/di/distrobox/package.nix
+++ b/pkgs/by-name/di/distrobox/package.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   makeWrapper,
   wget,
+  withNixMount ? true,
 }:
-
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "distrobox";
   version = "1.8.2.0";
@@ -40,8 +40,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/distrobox-generate-entry" \
       --prefix PATH ":" ${lib.makeBinPath [ wget ]}
 
-    mkdir -p $out/share/distrobox
-    echo 'container_additional_volumes="/nix:/nix"' > $out/share/distrobox/distrobox.conf
+    ${
+      if withNixMount then
+        ''
+          mkdir -p $out/share/distrobox
+          echo 'container_additional_volumes="/nix:/nix"' > $out/share/distrobox/distrobox.conf
+        ''
+      else
+        ""
+    }
   '';
 
   meta = with lib; {
