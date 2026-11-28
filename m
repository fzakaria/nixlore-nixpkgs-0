From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm: fix CVE-2026-133445
Date: Sat, 28 Nov 2026 00:02:24 +0000
Message-ID: <594398.patch.4e84f6325142@nixpkgs.nixlore.dev>
In-Reply-To: <594398@nixpkgs.nixlore.dev>
References: <594398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594398/commits/4e84f6325142e2a4d0eaf0d99f7cb09c35957955
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following security issue:

CVE-2026-133445
https://github.com/NixOS/nixpkgs/issues/594121
https://gitlab.gnome.org/GNOME/gdm/-/work_items/1112

Not-cherry-picked-because: 26.11 and unstable are on GNOME 51
---
 pkgs/by-name/gd/gdm/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index 6d6982df29e1..089cdac07260 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -131,6 +131,18 @@ stdenv.mkDerivation (finalAttrs: {
     # Set up the environment properly when launching sessions
     # https://github.com/NixOS/nixpkgs/issues/48255
     ./reset-environment.patch
+
+    # Required for gdm to build with the CVE-2026-133445 patch
+    (fetchpatch {
+      name = "session-worker-free-pam-environment-after-use.patch";
+      url = "https://gitlab.gnome.org/GNOME/gdm/-/commit/86510127d737975850b0d0fabe4fdf9d4fb3aafb.patch";
+      hash = "sha256-AGAdTzCmTyTEplzQxcW8hlvFOhds72YwtgaakHyL3GA=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-133445.patch";
+      url = "https://gitlab.gnome.org/GNOME/gdm/-/commit/1bfd9c5b175fec97d0fde5714d32c42726f694ec.patch";
+      hash = "sha256-JTihQ/NarldbUaHfZ0SE5epymfUESxBSJM2vTxSqjuY=";
+    })
   ];
 
   postPatch = ''
