From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minipro: 0.7.2 -> 0.7.4
Date: Thu, 01 Jan 2026 17:08:23 +0000
Message-ID: <475962.patch.49eb01509a6b@nixpkgs.nixlore.dev>
In-Reply-To: <475962@nixpkgs.nixlore.dev>
References: <475962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475962/commits/49eb01509a6b4231e6eb6eb7271559578bab9c7f
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minipro/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/minipro/package.nix b/pkgs/by-name/mi/minipro/package.nix
index 9f37f027622d..d112817247b6 100644
--- a/pkgs/by-name/mi/minipro/package.nix
+++ b/pkgs/by-name/mi/minipro/package.nix
@@ -4,21 +4,29 @@
   fetchFromGitLab,
   pkg-config,
   libusb1,
+  util-linux,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minipro";
-  version = "0.7.2";
+  version = "0.7.4";
 
   src = fetchFromGitLab {
     owner = "DavidGriffith";
     repo = "minipro";
     rev = finalAttrs.version;
-    hash = "sha256-NIaBN+T/EzYBhBtBEIvIAmqmksYDDiMJsWm9zCzZOxE=";
+    hash = "sha256-2Vi4NAKh+6N/at09egjS04ankEXnSHzsAIFSIau7jNc=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libusb1 ];
+  nativeBuildInputs = [
+    pkg-config
+    util-linux
+  ];
+  buildInputs = [
+    libusb1
+    zlib
+  ];
   makeFlags = [
     "VERSION=${finalAttrs.version}"
     "PREFIX=$(out)"
