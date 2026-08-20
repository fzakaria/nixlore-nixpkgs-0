From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evtest-qt: 0.2.0-unstable-2023-09-13 -> 0.3.0
Date: Thu, 20 Aug 2026 01:06:11 +0000
Message-ID: <554551.patch.94fed52e1884@nixpkgs.nixlore.dev>
In-Reply-To: <554551@nixpkgs.nixlore.dev>
References: <554551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554551/commits/94fed52e1884c36bc593f6dddfe411595bd1c214
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evtest-qt/package.nix | 35 +++++++++++++--------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ev/evtest-qt/package.nix b/pkgs/by-name/ev/evtest-qt/package.nix
index d6a84ff71472..80c3410ff69f 100644
--- a/pkgs/by-name/ev/evtest-qt/package.nix
+++ b/pkgs/by-name/ev/evtest-qt/package.nix
@@ -6,45 +6,44 @@
   fetchFromGitHub,
   fetchpatch,
   unstableGitUpdater,
+  pkg-config,
+  libevdev,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "evtest-qt";
-  version = "0.2.0-unstable-2023-09-13";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "Grumbel";
     repo = "evtest-qt";
-    rev = "fb087f4d3d51377790f1ff30681c48031bf23145";
-    hash = "sha256-gE47x1J13YZUVyB0b4VRyESIVCm3GbOXp2bX0TP97UU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ea0STAFjrP/0cx/+0kjolqvGdRnQxouA2w4JUhYueY8=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix build against gcc-13:
-    #   https://github.com/Grumbel/evtest-qt/pull/14
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/Grumbel/evtest-qt/commit/975dedcfd60853bd329f34d48ce4740add8866eb.patch";
-      hash = "sha256-gR/9oVhO4G9i7dn+CjvDAQN0KLXoX/fatpE0W3gXDc0=";
-    })
-  ];
+  strictDeps = true;
 
   nativeBuildInputs = [
     cmake
     libsForQt5.wrapQtAppsHook
+    pkg-config
   ];
 
-  buildInputs = [ libsForQt5.qtbase ];
-
-  passthru.updateScript = unstableGitUpdater { };
+  buildInputs = [
+    libsForQt5.qtbase
+    libevdev
+  ];
 
   meta = {
     description = "Simple input device tester for linux with Qt GUI";
     mainProgram = "evtest-qt";
     homepage = "https://github.com/Grumbel/evtest-qt";
-    maintainers = with lib.maintainers; [ alexarice ];
+    maintainers = with lib.maintainers; [
+      alexarice
+      lukas-sgx
+    ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Plus;
   };
-}
+})
