From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-desktop: fix cert detection on darwin
Date: Mon, 19 Oct 2026 22:27:03 +0000
Message-ID: <576146.patch.fc47e70d0259@nixpkgs.nixlore.dev>
In-Reply-To: <576146@nixpkgs.nixlore.dev>
References: <576146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576146/commits/fc47e70d02595577a3c4ee1ddbbcd3c353e13f1f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 4dec684f4dca..ed7fb6fcea95 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   stdenv,
   cmake,
   ninja,
@@ -26,6 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
   patches = [
     ./non-fatal-unique-app.patch
+
+    # fix cert detection on darwin
+    (fetchpatch {
+      url = "https://github.com/jellyfin/jellyfin-desktop/commit/7f04b8dd646d8b85e59ded399733a980fc8f4a65.patch";
+      hash = "sha256-cbq0m6N5C8/FjzT5ISvH9fIYOCHUf0hnDifR8mTj5fQ=";
+    })
   ];
 
   nativeBuildInputs = [
