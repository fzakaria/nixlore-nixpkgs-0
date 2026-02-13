From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rumno: 0-unstable-2025-08-13 -> 0.1.1
Date: Fri, 13 Feb 2026 07:32:07 +0000
Message-ID: <490033.patch.c1589e5ddbdb@nixpkgs.nixlore.dev>
In-Reply-To: <490033@nixpkgs.nixlore.dev>
References: <490033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490033/commits/c1589e5ddbdb6f1680d2681bfe90385b0ce622ae
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gtk-layer-shell for Wayland layer-shell support.
---
 pkgs/by-name/ru/rumno/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 561627b2bdb8..803833986e51 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -11,21 +11,22 @@
   atk,
   pango,
   harfbuzz,
+  gtk-layer-shell,
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "rumno";
-  version = "0-unstable-2025-08-13";
+  version = "0.1.1";
 
   src = fetchFromGitLab {
     owner = "ivanmalison";
     repo = "rumno";
-    rev = "a70bf6f05976b07ae5fdced2ab80d2b9e684fb92";
-    hash = "sha256-reJIYlTR6fI42EcYGwb5BmEPVtls+s1+mFd7/34oXBw=";
+    rev = "v${version}";
+    hash = "sha256-rwbZonmwoiVSQ5zHxHeJfdd5fb1zTZ638E841P1IoEA=";
   };
 
-  cargoHash = "sha256-z9nGePcVc+RPSMPb7CAPOfUMoVlP1MKo57aVFkd1DmE=";
+  cargoHash = "sha256-9O96f1CtS8KAZu9S7FJmMWrZW7LfTAvfPqehzj/Y5jE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage {
     atk
     pango
     harfbuzz
+    gtk-layer-shell
   ];
 
   passthru.updateScript = nix-update-script { };
