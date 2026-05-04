From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oguri: drop
Date: Mon, 04 May 2026 12:41:38 +0000
Message-ID: <516495.patch.6186a691b52f@nixpkgs.nixlore.dev>
In-Reply-To: <516495@nixpkgs.nixlore.dev>
References: <516495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516495/commits/6186a691b52f0b92bbd7b62be8f17c3f14d5698c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/oguri/package.nix | 48 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/og/oguri/package.nix

diff --git a/pkgs/by-name/og/oguri/package.nix b/pkgs/by-name/og/oguri/package.nix
deleted file mode 100644
index 35f2339cc981..000000000000
--- a/pkgs/by-name/og/oguri/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  meson,
-  ninja,
-  cairo,
-  gdk-pixbuf,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-}:
-
-stdenv.mkDerivation {
-  pname = "oguri";
-  version = "0-unstable-2020-12-19";
-
-  src = fetchFromGitHub {
-    owner = "vilhalmer";
-    repo = "oguri";
-    rev = "6937fee10a9b0ef3ad8f94f606c0e0d9e7dec564";
-    sha256 = "sXNvpI/YPDPd2cXQAfRO4ut21gSCXxbo1DpaZmHJDYQ=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    wayland-scanner
-  ];
-  buildInputs = [
-    cairo
-    gdk-pixbuf
-    wayland
-    wayland-protocols
-  ];
-
-  meta = {
-    homepage = "https://github.com/vilhalmer/oguri/";
-    description = "Very nice animated wallpaper daemon for Wayland compositors";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    inherit (wayland.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin; # this should be enfoced by wayland platforms in the future
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a0449bd200b5..0a62f8a329f8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1540,6 +1540,7 @@ mapAliases {
   obb = throw "obb has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
+  oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived. Please see https://github.com/vilhalmer/oguri#notice-unmaintained for upstream's suggested replacements."; # Added 2026-05-04
   oil = throw "'oil' has been renamed to/replaced by 'oils-for-unix'"; # Converted to throw 2025-10-27
   olaris-server = throw "'olaris-server' has been removed as it failed to build since 2024"; # Added 2026-01-15
   oneDNN = onednn; # Added 2026-02-08
