From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: fix build with vulkan-headers 1.4.350+
Date: Thu, 17 Sep 2026 11:01:09 +0000
Message-ID: <564173.patch.03d6863dcc1b@nixpkgs.nixlore.dev>
In-Reply-To: <564173@nixpkgs.nixlore.dev>
References: <564173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564173/commits/03d6863dcc1bddf633dd2f4b9ad1454cf3a65d45
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warzone2100/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 79c6fbeffa95..c208e2c85c95 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   cmake,
   ninja,
   p7zip,
@@ -57,6 +58,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-le5NW4hoDqGxzyMLZ+qEAo4IokWLhGBayff7nrl8Tjc=";
   };
 
+  # Build and runtime compatibility with vulkan-headers 1.4.350+, backported
+  # from upstream master. Can be dropped on the next version bump.
+  # https://github.com/Warzone2100/warzone2100/pull/4918
+  # https://github.com/Warzone2100/warzone2100/pull/5026
+  patches = [
+    (fetchpatch {
+      name = "vulkan-headers-1.4.350-drop-deprecated-colorspace-alias.patch";
+      url = "https://github.com/Warzone2100/warzone2100/commit/8701c62ae68ca70da43ec915cbf6776c492e6656.patch";
+      hash = "sha256-Rk6Hq5d78ZZfr2/Ar1LFrG40rjuVBdvVLs5InVBPn58=";
+    })
+    (fetchpatch {
+      name = "vulkan-headers-1.4.357-dispatch-loader-init.patch";
+      url = "https://github.com/Warzone2100/warzone2100/commit/8f1c344b8c5dca71f2bbdd28278fd8c82ffb3e28.patch";
+      hash = "sha256-CfK05EQKR5RcRvc7tmiF5VU/9lwzbVmiU58lXwYivQQ=";
+    })
+  ];
+
   buildInputs = [
     sdl3
     libtheora
