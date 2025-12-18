From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdfgo: drop
Date: Thu, 18 Dec 2025 04:03:06 +0000
Message-ID: <471873.patch.2ae024dbf107@nixpkgs.nixlore.dev>
In-Reply-To: <471873@nixpkgs.nixlore.dev>
References: <471873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471873/commits/2ae024dbf10740a2704a8033242d5a07be3d9e10
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://github.com/NixOS/nixpkgs/issues/471645
---
 pkgs/by-name/td/tdfgo/package.nix | 29 -----------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/td/tdfgo/package.nix

diff --git a/pkgs/by-name/td/tdfgo/package.nix b/pkgs/by-name/td/tdfgo/package.nix
deleted file mode 100644
index d9841c72fb2b..000000000000
--- a/pkgs/by-name/td/tdfgo/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule {
-  pname = "tdfgo";
-  version = "0-unstable-2022-08-25";
-
-  src = fetchFromGitHub {
-    owner = "digitallyserviced";
-    repo = "tdfgo";
-    rev = "9f0b3315eed32409639a05aca55d7a0252681193";
-    sha256 = "sha256-Lr4+bXdVxYbCXKVzE+fjeLD559HuABK6lOLJ0sBBGNY=";
-  };
-
-  vendorHash = "sha256-T6PSs5NfXSXvzlq67rIDbzURyA+25df3nMMfufo0fow=";
-
-  meta = {
-    description = "TheDraw font parser and console text renderer";
-    longDescription = "Supports more fonts than `tdfiglet`, and packs more features.";
-    homepage = "https://github.com/digitallyserviced/tdfgo";
-    license = lib.licenses.cc0;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ crinklywrappr ];
-    mainProgram = "tdfgo";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a29a1e02b88..4e9ffa7b1a92 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1568,6 +1568,7 @@ mapAliases {
   tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
   tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
   tdesktop = throw "'tdesktop' has been renamed to/replaced by 'telegram-desktop'"; # Converted to throw 2025-10-27
+  tdfgo = throw "'tdfgo' has been removed because it was removed from upstream"; # Added 2025-12-18
   tdlib-purple = throw "'tdlib-purple' has been renamed to/replaced by 'pidginPackages.tdlib-purple'"; # Converted to throw 2025-10-27
   tdom = throw "'tdom' has been renamed to/replaced by 'tclPackages.tdom'"; # Converted to throw 2025-10-27
   teamspeak5_client = throw "'teamspeak5_client' has been renamed to/replaced by 'teamspeak6-client'"; # Converted to throw 2025-10-27
