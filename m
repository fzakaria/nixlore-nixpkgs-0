From: "soup6020" <ecallaghan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-bare: Fix deadlock in flush_wayland_fd() when using Wayland Vulkan driver
Date: Thu, 28 Aug 2025 23:08:58 +0000
Message-ID: <438064.patch.84ab0609ace7@nixpkgs.nixlore.dev>
In-Reply-To: <438064@nixpkgs.nixlore.dev>
References: <438064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438064/commits/84ab0609ace7f82266e1608742030a8e062d20ba
X-GitHub-Login: soup6020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 10f22acba898..9d8e8c5aaebd 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   dbus,
   fetchFromGitHub,
+  fetchpatch,
   ffmpeg,
   flac,
   freetype,
@@ -67,6 +68,13 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
   };
 
+  extraPatches = [
+    (fetchpatch {
+      url = "https://github.com/libretro/RetroArch/commit/2bc0a25e6f5cf2b67b183792886e24c2ec5d448e.patch";
+      sha256 = "sha256-gkpBql5w/xUpddv/6sePb5kZ5gy9huStDthmvoz6Qbk=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     qt5.wrapQtAppsHook
