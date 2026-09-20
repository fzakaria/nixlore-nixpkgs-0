From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cockpit: unpin Python 3.12
Date: Sun, 20 Sep 2026 16:09:09 +0000
Message-ID: <565276.patch.994c49b8e526@nixpkgs.nixlore.dev>
In-Reply-To: <565276@nixpkgs.nixlore.dev>
References: <565276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565276/commits/994c49b8e526b08a3bbc2c700894358e70307bae
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome, I guess.
---
 pkgs/by-name/co/cockpit/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index 75d89cb1a158..12c86202d606 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -34,7 +34,7 @@
   pam,
   pkg-config,
   polkit,
-  python312Packages,
+  python3Packages,
   removeReferencesTo,
   sscg,
   systemd,
@@ -45,13 +45,6 @@
   withBranding ? true,
   nixos-icons,
 }:
-
-let
-  # Pinned to 3.12 due to cockpit-zfs dependency py-libzfs not being compatible
-  # with 3.13+
-  python3Packages = python312Packages;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit";
   version = "366";
