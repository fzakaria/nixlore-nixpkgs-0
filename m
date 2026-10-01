From: "temidaradev" <temidaradev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] kopuz: 0.8.2 -> 0.9.0
Date: Thu, 01 Oct 2026 20:38:50 +0000
Message-ID: <569167.patch.bceb418b0265@nixpkgs.nixlore.dev>
In-Reply-To: <569167@nixpkgs.nixlore.dev>
References: <569167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569167/commits/bceb418b026504d0e907d62a6327c5244311909f
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ac45438aa865d8df5b8a0c5423c60ece015a0ee)
---
 pkgs/by-name/ko/kopuz/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index 28fa8650215e..834a93e53ff5 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -10,6 +10,7 @@
   dioxus-cli,
   yt-dlp,
   fetchFromGitHub,
+  fetchurl,
   libopus,
   # Linux only
   wrapGAppsHook3,
@@ -24,20 +25,37 @@
   libayatana-appindicator,
 }:
 
+let
+  rustyV8Version = "130.0.7";
+  rustyV8Target = stdenv.hostPlatform.rust.rustcTarget;
+  rustyV8Hashes = {
+    "aarch64-apple-darwin" = "sha256-9tvQD08OdW6GoNnx/3vgS27D9Aj9YdQdNJ9SgNvwAOo=";
+    "aarch64-unknown-linux-gnu" = "sha256-vu/ns1q+53FZ98tVCWZmsHYwwRBH1fOnTdBlhjcpkVo=";
+    "x86_64-unknown-linux-gnu" = "sha256-pkdsuU6bAkcIHEZUJOt5PXdzK424CEgTLXjLtQ80t10=";
+  };
+  librustyV8 = fetchurl {
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${rustyV8Version}/librusty_v8_release_${rustyV8Target}.a.gz";
+    hash =
+      rustyV8Hashes.${rustyV8Target}
+        or (throw "no prebuilt librusty_v8 hash for target ${rustyV8Target}");
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "kopuz";
-  version = "0.8.2";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Kopuz-org";
     repo = "kopuz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d6wSefvx2KT1EyhLq2pn9MSDtW+AvDj7WVz27MJeTmg=";
+    hash = "sha256-e3cPRxaUIbxXRQqGXRf9rVLP97eVGnz/D24O8WGDJcA=";
   };
 
-  cargoHash = "sha256-fr65eE8wFWtW/PT5ZACGMcNCo/QNo9xf39LVBQMGLVk=";
+  cargoHash = "sha256-69FjH+cXaqsviDUlAGnkPrvxKVq0w3LXDwgEraoaEGA=";
+
+  env.RUSTY_V8_ARCHIVE = librustyV8;
 
   nativeBuildInputs = [
     pkg-config
