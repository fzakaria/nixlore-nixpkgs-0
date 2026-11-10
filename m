From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ratspeak: 1.0.40 -> 1.0.43, fix build, update license
Date: Tue, 10 Nov 2026 22:52:29 +0000
Message-ID: <586444.patch.1cfe06cbe7fc@nixpkgs.nixlore.dev>
In-Reply-To: <586444@nixpkgs.nixlore.dev>
References: <586444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586444/commits/1cfe06cbe7fc683128490b8861917f6b360383a5
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link against system SQLite to fix the build failure [0].

As of v1.0.42 Ratspeak is licensed under the Reticulum license [1]. The
bundled crates lrgp-rs and rsLXST are distributed under the MIT license
[2] and a custom, non-free license [3], respectively. See NOTICE [4] in
the Ratspeak repo for details.

ZHF: https://github.com/NixOS/nixpkgs/issues/584347

[0]: https://hydra.nixos.org/build/352693839
[1]: https://github.com/ratspeak/Ratspeak/commit/d6eeaf3fb4
[2]: https://github.com/ratspeak/lrgp-rs/blob/ratspeak-v1.0.43/LICENSE
[3]: https://github.com/ratspeak/rsLXST/blob/ratspeak-v1.0.43/LICENSE
[4]: https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE
---
 pkgs/by-name/ra/ratspeak/package.nix | 42 +++++++++++++++++++---------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
index 3f30917be322..945adcf3dd9b 100644
--- a/pkgs/by-name/ra/ratspeak/package.nix
+++ b/pkgs/by-name/ra/ratspeak/package.nix
@@ -16,6 +16,7 @@
   udev,
   webkitgtk_4_1,
   wrapGAppsHook4,
+  sqlite,
 }:
 
 let
@@ -26,38 +27,38 @@ let
   rsReticulum = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsReticulum";
-    tag = "ratspeak-v1.0.40";
-    hash = "sha256-ylMT47isbfKwDJPmDoqzaYUfgWdZIkZnBuPupRleijw=";
+    tag = "ratspeak-v1.0.43";
+    hash = "sha256-9B+Hn1fCoD9lE+Nmc8o2u3X96rgJXMWY/6Sakm6cCnU=";
   };
   rsLXMF = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXMF";
-    tag = "ratspeak-v1.0.40";
-    hash = "sha256-4lzyNniGFW9GnS3tNNYQgGNy1L4TmXqrDsqAydr0i7o=";
+    tag = "ratspeak-v1.0.43";
+    hash = "sha256-j7CjS5UUj6nOCZT7yu7tv20u4JTjKcFxEQVg1MTTbeA=";
   };
   rsLXST = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsLXST";
-    tag = "ratspeak-v1.0.40";
-    hash = "sha256-8qLUHVDyGu62Ri6n5fYf/SnH+glNDfSzS4+TUEgERH4=";
+    tag = "ratspeak-v1.0.43";
+    hash = "sha256-e8+Ary6VpZ/WZJL1si5LqjzQhYD7QNN6o81cOjQCN8g=";
   };
   lrgp-rs = fetchFromGitHub {
     owner = "ratspeak";
     repo = "lrgp-rs";
-    tag = "ratspeak-v1.0.40";
-    hash = "sha256-5blj3uHqFs4hnIKX49LV2wpLCEutKCM95F7AtrBBNLA=";
+    tag = "ratspeak-v1.0.43";
+    hash = "sha256-9BC58C3PGT/wIUwMti08b457feGkB0BT8WbOOLj0V6Q=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ratspeak";
-  version = "1.0.40";
+  version = "1.0.43";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "Ratspeak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OtgTRW/I0tFLoQ6ZBvvoZVSnLj7/y3e5ZuDGQNRr8No=";
+    hash = "sha256-JD8cxnh5vYgAZsKroJpy6yRxdAhI/ZI4dB0q4zwQ2N0=";
   };
 
   # The app expects the protocol repos next to its own checkout.
@@ -69,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod -R u+w rsReticulum rsLXMF rsLXST lrgp-rs
   '';
 
-  cargoHash = "sha256-jkldUxZ76cBYa/7/KGv2M+zeOJJCh1P8RBcp6iuES7Q=";
+  cargoHash = "sha256-VXduGeMzGvuMLUa/tFk0N+zmbDqh8cwZGs5IAYGHxLQ=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
@@ -80,7 +81,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     dbus
     glib-networking
@@ -110,7 +114,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Reticulum and LXMF client with messaging, file sharing, voice calls and LoRa support";
     homepage = "https://github.com/ratspeak/Ratspeak";
     changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.agpl3Plus;
+    license =
+      with lib.licenses;
+      # https://github.com/ratspeak/Ratspeak/blob/v1.0.43/NOTICE
+      AND [
+        # Ratspeak, rsReticulum, rsLXMF
+        reticulum
+        # lrgp-rs
+        mit
+        # rsLXST is distributed under a non-free license that only allows
+        # unmodified, non-commercial use with Ratspeak.
+        # https://github.com/ratspeak/rsLXST/blob/ratspeak-v1.0.43/LICENSE
+        unfreeRedistributable
+      ];
     maintainers = with lib.maintainers; [ eldios ];
     platforms = lib.platforms.linux;
     mainProgram = "ratspeak";
