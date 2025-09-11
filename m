From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] wleave: 0.5.1 -> 0.6.2
Date: Thu, 11 Sep 2025 17:07:17 +0000
Message-ID: <442100.patch.1c2ca623a09e@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/1c2ca623a09e661320b36246e114e01370192776
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/wl/wleave/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wl/wleave/package.nix b/pkgs/by-name/wl/wleave/package.nix
index f9ffefb4e40d..88be28510231 100644
--- a/pkgs/by-name/wl/wleave/package.nix
+++ b/pkgs/by-name/wl/wleave/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
+
+  # Deps
   installShellFiles,
   pkg-config,
   scdoc,
@@ -10,20 +13,22 @@
   glib,
   gtk4,
   gtk4-layer-shell,
-  nix-update-script,
+  libadwaita,
+  librsvg,
+  libxml2,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "wleave";
-  version = "0.5.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "AMNatty";
     repo = "wleave";
     rev = version;
-    hash = "sha256-xl0JOepQDvYdeTv0LFYzp8QdufKXkayJcHklLBjupeA=";
+    hash = "sha256-+0EKnaxRaHRxRvhASuvfpUijEZJFimR4zSzOyC3FOkQ=";
   };
 
-  cargoHash = "sha256-csnArsVk/Ifhi3aO3bSG0mkSA81KACxR/xC1L8JJfmc=";
+  cargoHash = "sha256-MRVWiQNzETFbWeKwYeoXSUY9gncRCsYdPEZhpOKcTvA=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -37,18 +42,21 @@ rustPlatform.buildRustPackage rec {
     glib
     gtk4
     gtk4-layer-shell
+    libadwaita
+    librsvg
+    libxml2
   ];
 
   postPatch = ''
-    substituteInPlace style.css \
-      --replace-fail "/usr/share/wleave" "$out/share/${pname}"
-
-    substituteInPlace src/main.rs \
+    substituteInPlace src/config.rs \
       --replace-fail "/etc/wleave" "$out/etc/${pname}"
+
+    substituteInPlace layout.json \
+      --replace-fail "/usr/share/wleave" "$out/share/${pname}"
   '';
 
   postInstall = ''
-    install -Dm644 -t "$out/etc/wleave" {"style.css","layout"}
+    install -Dm644 -t "$out/etc/wleave" {"style.css","layout.json"}
     install -Dm644 -t "$out/share/wleave/icons" icons/*
 
     for f in man/*.scd; do
