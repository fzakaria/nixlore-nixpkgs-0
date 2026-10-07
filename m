From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] conky: 1.22.3 -> 1.25.3
Date: Wed, 07 Oct 2026 15:17:52 +0000
Message-ID: <571361.patch.8ea74e716f62@nixpkgs.nixlore.dev>
In-Reply-To: <571361@nixpkgs.nixlore.dev>
References: <571361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571361/commits/8ea74e716f625c82e1fa62cf6fbf066c0b268d2c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/brndnmtthws/conky/releases/tag/v1.23.0
https://github.com/brndnmtthws/conky/releases/tag/v1.24.0
https://github.com/brndnmtthws/conky/releases/tag/v1.25.3

Upstream now always links XInput2 when building with X11 support and
fails to configure without it, so add libxi to the X11 inputs.

Built on x86_64-linux with Lua 5.4; upstream CTest passed 46 tests with
3 skipped because they need an X11 display.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/conky/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 04e634739465..3dd68b4445d8 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -31,6 +31,7 @@
   freetype,
   libxft,
   libxext,
+  libxi,
   libx11,
   libsm,
   libice,
@@ -95,13 +96,13 @@ assert extrasSupport -> python3 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conky";
-  version = "1.22.3";
+  version = "1.25.3";
 
   src = fetchFromGitHub {
     owner = "brndnmtthws";
     repo = "conky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WZjYs68/u7XUUriLPW3VMJIFP/HsnraHT6w84usQMYM=";
+    hash = "sha256-/8//pgnn1IKlyc6UXVZPXeA5THZu4oo9ktIGpvt+hUY=";
   };
 
   # pkg-config doesn't detect wayland-scanner in cross-compilation for some reason
@@ -139,6 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libx11
     libxext
+    libxi
     libxft
     libxfixes
     libsm
