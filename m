From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: backport patch for Qt 6.12.1 support
Date: Sun, 06 Dec 2026 06:21:24 +0000
Message-ID: <598219.patch.8cc393f321de@nixpkgs.nixlore.dev>
In-Reply-To: <598219@nixpkgs.nixlore.dev>
References: <598219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598219/commits/8cc393f321dece9d1bb4562dc3275735a5d65a6d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/nextcloud/desktop/pull/11432

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit aa6a30dba3c139f3b934cadd8c8a473d776edd05)
https://hydra.nixos.org/build/356145648
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 454f501d2b29..1cac98e041cd 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -2,6 +2,7 @@
   lib,
   gitUpdater,
   fetchFromGitHub,
+  fetchpatch2,
   qt6Packages,
   stdenv,
   cmake,
@@ -43,6 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
+    # https://github.com/nextcloud/desktop/pull/11432
+    (fetchpatch2 {
+      name = "nextcloud-qt6.12.1-support.patch";
+      url = "https://github.com/nextcloud/desktop/commit/92686eb1eb2a2ae93170808338141e3d5823b13e.diff?full_index=1";
+      hash = "sha256-jYsh5+1kuWnPPVi0B1kOnjEGIAdiod1/shb8nFb4SB0=";
+    })
   ];
 
   postPatch = ''
