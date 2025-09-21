From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] jellyfin-media-player: backport patch for cmake 4 compatibility
Date: Sun, 21 Sep 2025 05:32:02 +0000
Message-ID: <444862.patch.7fe77ece6081@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/7fe77ece6081fd8232fc9e50f8797d503dc8febb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/jellyfin-media-player/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
index 57300cd86484..15c9748675d6 100644
--- a/pkgs/applications/video/jellyfin-media-player/default.nix
+++ b/pkgs/applications/video/jellyfin-media-player/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   mkDerivation,
   stdenv,
   SDL2,
@@ -38,6 +39,12 @@ mkDerivation rec {
     ./fix-web-path.patch
     # disable update notifications since the end user can't simply download the release artifacts to update
     ./disable-update-notifications.patch
+
+    # cmake 4 compatibility
+    (fetchpatch {
+      url = "https://github.com/jellyfin/jellyfin-media-player/commit/6c5c603a1db489872832ed560581d98fdee89d6f.patch";
+      hash = "sha256-Blq7y7kOygbZ6uKxPJl9aDXJWqhE0jnM5GNEAwyQEA0=";
+    })
   ];
 
   buildInputs = [
