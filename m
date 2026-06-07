From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] cargo-tauri_1: drop
Date: Sun, 07 Jun 2026 22:46:44 +0000
Message-ID: <529295.patch.5eea0aaba059@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/5eea0aaba059e410cbbcb72d95cb102bd5d6b748
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tauri v1 requires webkitgtk 4.0 and libsoup 2.4 to be inputs of all of
its users. The former was dropped in August 2025 and the latter is now
being dropped. Given that it is unusable in-tree, and has no in-tree
dependents besides alexandria (which is now dropped) we remove it here.
---
 pkgs/by-name/ca/cargo-tauri_1/package.nix | 68 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cargo-tauri_1/package.nix

diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
deleted file mode 100644
index 167596c9f2fc..000000000000
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  bzip2,
-  pkg-config,
-  rustPlatform,
-  xz,
-  zstd,
-  cargo-tauri,
-}:
-
-cargo-tauri.overrideAttrs (
-  finalAttrs: oldAttrs: {
-    version = "1.6.6";
-
-    src = oldAttrs.src.override {
-      hash = "sha256-UE/mJ0WdbVT4E1YuUCtu80UB+1WR+KRWs+4Emy3Nclc=";
-    };
-
-    patches = [ ];
-
-    postPatch = "";
-
-    # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
-    # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
-    sourceRoot = "${finalAttrs.src.name}/tooling/cli";
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      hash = "sha256-kAaq6Kam3e5n8569Y4zdFEiClI8q97XFX1hBD7NkUqw=";
-    };
-
-    nativeBuildInputs = oldAttrs.nativeBuildInputs or [ ] ++ [ pkg-config ];
-
-    buildInputs = [
-      # Required by `zip` in `tauri-bundler`
-      bzip2
-      zstd
-    ]
-    # Required by `rpm` in `tauri-bundler`
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ xz ];
-
-    env = {
-      ZSTD_SYS_USE_PKG_CONFIG = true;
-    };
-
-    passthru = {
-      inherit (oldAttrs.passthru) hook gst-plugin;
-      tests = { inherit (oldAttrs.passthru.tests) version; };
-    };
-
-    meta = {
-      inherit (oldAttrs.meta)
-        description
-        homepage
-        changelog
-        license
-        maintainers
-        mainProgram
-        ;
-    };
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 635a519c1362..88297921e6ee 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -435,6 +435,7 @@ mapAliases {
   cargo-espflash = throw "'cargo-espflash' has been renamed to/replaced by 'espflash'"; # Converted to throw 2025-10-27
   cargo-raze = throw "'cargo-raze' has been removed, as it is unmaintained"; # Added 2026-05-04
   cargo-sync-readme = throw "'cargo-sync-readme' has been removed because upstream 404s"; # Converted to throw 2025-12-18
+  cargo-tauri_1 = throw "'cargo-tauri_1' has been removed as it required webkitgtk 4.0 and libsoup 2.4"; # Added 2026-06-07
   cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
   carp = throw "'carp' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
