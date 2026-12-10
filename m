From: "Katherine Jennifer Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] desk-exec: remove
Date: Thu, 10 Dec 2026 20:37:36 +0000
Message-ID: <600489.patch.32bdf86657d3@nixpkgs.nixlore.dev>
In-Reply-To: <600489@nixpkgs.nixlore.dev>
References: <600489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600489/commits/32bdf86657d3f20e1b2f219ff40020e4f8bff6d5
X-GitHub-Login: AxerTheAxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this program is no longer maintained and is not archived.

https://github.com/AxerTheAxe/desk-exec
---
 pkgs/by-name/de/desk-exec/package.nix | 40 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/de/desk-exec/package.nix

diff --git a/pkgs/by-name/de/desk-exec/package.nix b/pkgs/by-name/de/desk-exec/package.nix
deleted file mode 100644
index d712e9d7ad7b..000000000000
--- a/pkgs/by-name/de/desk-exec/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "desk-exec";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "AxerTheAxe";
-    repo = "desk-exec";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-bJLdd07IAf+ba++vtS0iSmeQSGygwSVNry2bHTDAgjE=";
-  };
-
-  cargoHash = "sha256-lwc+zth4qCynErG3ldUnu/lX4NfZfxn+XDzJA/kp7S4=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    pushd target/${stdenv.hostPlatform.config}/release/dist
-      installShellCompletion desk-exec.{bash,fish}
-      installShellCompletion _desk-exec
-      installManPage desk-exec.1
-    popd
-  '';
-
-  meta = {
-    description = "Execute programs defined in XDG desktop entries directly from the command line";
-    homepage = "https://github.com/AxerTheAxe/desk-exec";
-    license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.axertheaxe ];
-    mainProgram = "desk-exec";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d2bc259733fd..a5ff4f2ccfbd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -746,6 +746,7 @@ mapAliases {
   dejavu_fontsEnv = throw "'dejavu_fontsEnv' has been removed as its content is identical to 'dejavu_fonts'."; # Added 2026-09-25
   deltachat-cursed = throw "'deltachat-cursed' has been renamed to/replaced by 'arcanechat-tui'"; # Converted to throw 2025-10-27
   deltatouch = throw "'deltatouch' has been removed as it depended on qt5 webengine which reached EOL"; # Added 2026-04-25
+  desk-exec = throw "'desk-exec' has been removed as it is no longer maintained"; # Added 2026-12-10
   desktop-postflop = throw "'desktop-postflop' has been removed as it has been unmaintained upstream since October 2023 and depended on webkitgtk 4.0"; # Added 2026-06-07
   devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
   devmem2 = throw "'devmem2' has been removed due to being broken and lack of maintenance. Consider using the devmem command from 'busybox' or 'toybox'."; # Added 2026-07-24
