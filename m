From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xorg-server: 21.1.24 -> 21.1.25
Date: Sun, 01 Nov 2026 05:15:06 +0000
Message-ID: <581653.patch.7542f840fab8@nixpkgs.nixlore.dev>
In-Reply-To: <581653@nixpkgs.nixlore.dev>
References: <581653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581653/commits/7542f840fab82c975a82e5dada6cbf6f388c38e1
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-server/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 9a9f64b499d4..f5731276d101 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -11,6 +11,7 @@
   # deps
   dbus,
   dri-pkgconfig-stub,
+  fetchpatch,
   font-util,
   libdrm,
   libepoxy,
@@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   # `xvfb` inherits `version` and `src` from here, leading to many rebuilds. If
   # necessary, these can be moved out of lockstep in order to merge updates
   # quickly.
-  version = "21.1.24";
+  version = "21.1.25";
 
   outputs = [
     "out"
@@ -69,10 +70,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xorg-server-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Gk6zbKZcw7G5NlZtZ3qXhuE8Ec1YBulRrFXz9c45hK8=";
+    hash = "sha256-atTjx7WaMJsyyS5cFc4SZxEPnhPxrHjaYjYaYo2hoOs=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+  patches = [
+    # Revert "damage: Unlink a damage from the list it was actually inserted on"
+    # Upstream broke AMD drivers see issue below.
+    # https://gitlab.freedesktop.org/xorg/xserver/-/issues/1930
+    (fetchpatch {
+      name = "revert-damage-unlink-abi-break.patch";
+      url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/a10192e7c3237a707e9bb712a566e2f14415dddd.patch";
+      hash = "sha256-vtloUZrdtQ9L56KhNy7m3praW9KmeMmwVGM+rX5EmUw=";
+    })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     ./darwin/bundle_main.patch
     ./darwin/find-cpp.patch
     ./darwin/stub.patch
