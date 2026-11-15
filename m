From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vibe: drop
Date: Sun, 15 Nov 2026 08:11:01 +0000
Message-ID: <588510.patch.dc828aeb899f@nixpkgs.nixlore.dev>
In-Reply-To: <588510@nixpkgs.nixlore.dev>
References: <588510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588510/commits/dc828aeb899f3518d7a4967339d5f2ca771ae4f2
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-vibe/package.nix | 41 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cargo-vibe/package.nix

diff --git a/pkgs/by-name/ca/cargo-vibe/package.nix b/pkgs/by-name/ca/cargo-vibe/package.nix
deleted file mode 100644
index 6c5b8df91893..000000000000
--- a/pkgs/by-name/ca/cargo-vibe/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  dbus,
-  udev,
-  openssl,
-}:
-rustPlatform.buildRustPackage {
-  pname = "cargo-vibe";
-  version = "0-unstable-2022-12-29";
-
-  src = fetchFromGitHub {
-    owner = "Shadlock0133";
-    repo = "cargo-vibe";
-    rev = "a54d87b080ff7d8b3207f83f8f434b226572f0fe";
-    hash = "sha256-0IwxbMcRH+6WgrzpcU5zfRuKs80XY0mDBjDE9DBnOFk=";
-  };
-
-  cargoHash = "sha256-qQLBq3jV3Ii/8KDTNRPi0r2KnJDtFIJURNx9zTsGDMQ=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus
-    openssl
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux udev;
-
-  meta = {
-    description = "Cargo x Buttplug.io";
-    mainProgram = "cargo-vibe";
-    homepage = "https://github.com/shadlock0133/cargo-vibe";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ _999eagle ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc9a98fc6d6d..b5d72f4f5747 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -494,6 +494,7 @@ mapAliases {
   cargo-raze = throw "'cargo-raze' has been removed, as it is unmaintained"; # Added 2026-05-04
   cargo-sync-readme = throw "'cargo-sync-readme' has been removed because upstream 404s"; # Converted to throw 2025-12-18
   cargo-tauri_1 = throw "'cargo-tauri_1' has been removed as it required webkitgtk 4.0 and libsoup 2.4"; # Added 2026-06-07
+  cargo-vibe = throw "'cargo-vibe' has been removed because upstream 404s"; # Added 2026-11-15
   cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
   carp = throw "'carp' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
