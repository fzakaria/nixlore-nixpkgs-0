From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] rpcs3: use pins.nix to pin ffmpeg_7
Date: Sun, 23 Nov 2025 21:57:48 +0000
Message-ID: <464396.patch.02930b39fdfd@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/02930b39fdfdfdc46b469826c196d5aa90153ea0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 4 ++--
 pkgs/by-name/rp/rpcs3/pins.nix    | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/rp/rpcs3/pins.nix

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 4fea7834c994..109f71454fe2 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -14,7 +14,7 @@
   vulkan-loader,
   libpng,
   libSM,
-  ffmpeg_7,
+  ffmpeg,
   libevdev,
   libusb1,
   zlib,
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
     vulkan-loader
     libpng
-    ffmpeg_7
+    ffmpeg
     libevdev
     zlib
     libusb1
diff --git a/pkgs/by-name/rp/rpcs3/pins.nix b/pkgs/by-name/rp/rpcs3/pins.nix
new file mode 100644
index 000000000000..87892a11e15e
--- /dev/null
+++ b/pkgs/by-name/rp/rpcs3/pins.nix
@@ -0,0 +1,4 @@
+{ ffmpeg_7 }:
+{
+  ffmpeg = ffmpeg_7;
+}
