From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: pin tensorflow to python313
Date: Fri, 17 Jul 2026 23:32:32 +0000
Message-ID: <543085.patch.131ead25f89e@nixpkgs.nixlore.dev>
In-Reply-To: <543085@nixpkgs.nixlore.dev>
References: <543085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543085/commits/131ead25f89e3b4fa4bbc40f8c6b09b4f2f187a7
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 32abb4cf2f46..41e70e73a102 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   coreutils,
-  python3,
+  python313,
   src,
   version,
   pkg-config,
@@ -11,6 +11,9 @@
 }:
 
 let
+  # tensorflow does not yet support python314: https://github.com/tensorflow/tensorflow/issues/102890
+  python3 = python313;
+
   # we need to copy these, to add the symlinks, so the linker actually finds these libraries
   libtensorflow = symlinkJoin {
     name = "libtensorflow";
