From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: build with debug assertions disabled
Date: Fri, 02 Oct 2026 07:08:30 +0000
Message-ID: <569325.patch.7f4f63622413@nixpkgs.nixlore.dev>
In-Reply-To: <569325@nixpkgs.nixlore.dev>
References: <569325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569325/commits/7f4f63622413e8d3004624ab260314b0f5f0b8e4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is faster and also allows some applications that are holding things
horribly wrong (*cough* SteamVR *cough*) to at least appear to function.
---
 pkgs/development/libraries/mesa/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 50094b9f3ca9..f771869d3efc 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -201,6 +201,10 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "--sysconfdir=/etc"
 
+    # Disable debug assertions for performance/compatibility
+    # https://gitlab.freedesktop.org/mesa/mesa/-/blob/main/docs/meson.rst?ref_type=heads#options
+    (lib.mesonBool "b_ndebug" true)
+
     # What to build
     (lib.mesonOption "platforms" (lib.concatStringsSep "," eglPlatforms))
     (lib.mesonOption "gallium-drivers" (lib.concatStringsSep "," galliumDrivers))
