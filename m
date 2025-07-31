From: "BENDI" <dev@bendipowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freac: Fix crash when selecting output folder
Date: Thu, 31 Jul 2025 18:02:47 +0000
Message-ID: <429910.patch.bd0d5449c00e@nixpkgs.nixlore.dev>
In-Reply-To: <429910@nixpkgs.nixlore.dev>
References: <429910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429910/commits/bd0d5449c00e16d6361d3f13519562c2083e6766
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to select an output directory, the program crashes with
`(freac:353602): GLib-GIO-ERROR **: 19:36:13.261: No GSettings schemas
are installed on the system`.

Adding `wrapGAppsHook3` to `buildInputs` fixes this.
---
 pkgs/by-name/fr/freac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
index 15f374baf8bb..7e65b0f43e88 100644
--- a/pkgs/by-name/fr/freac/package.nix
+++ b/pkgs/by-name/fr/freac/package.nix
@@ -6,6 +6,7 @@
   boca,
   smooth,
   systemd,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
     boca
     smooth
     systemd
+    wrapGAppsHook3
   ];
 
   makeFlags = [
