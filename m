From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] github-copilot-app: 1.1.32 -> 1.5.0
Date: Fri, 30 Oct 2026 15:05:46 +0000
Message-ID: <581008.patch.5475b2fde26a@nixpkgs.nixlore.dev>
In-Reply-To: <581008@nixpkgs.nixlore.dev>
References: <581008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581008/commits/5475b2fde26a033cc51a21ebdc7de5ce85cdcd4c
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-app/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 39f933d432bf..fef53f8badf1 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -18,26 +18,29 @@
   webkitgtk_4_1,
   atk,
   libsoup_3,
+  libpulseaudio,
+  onnxruntime,
+  onnxruntime-genai,
   openssl_3_5,
   libayatana-appindicator,
 }:
 
 let
   pname = "github-copilot-app";
-  version = "1.1.32";
+  version = "1.5.0";
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-x64.deb";
-      hash = "sha256-bOfgGPjdn4TgKbnYHutfBd6u8j1U+WKhB0t3iRv/VBU=";
+      hash = "sha256-R0tVgDreodeyjbIM/iXsUVhULqIll5W0S0nTOL+NMsM=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-linux-arm64.deb";
-      hash = "sha256-HRjyzwA99a7Pl+P6Iw6zYV6H6n5aLeH0MJgIlKYtoao=";
+      hash = "sha256-R//1Ukfaf/punAzTOscSFLWcwzlJk0+e9Eia4CU7MbU=";
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/github/app/releases/download/v${version}/GitHub-Copilot-darwin-arm64.dmg";
-      hash = "sha256-kXggAP7sFODF2N5CkepsaHLK6c9HOmtGBy8G9CgIf3c=";
+      hash = "sha256-b3y0VuALeEnhnxBxwF0trWTYLbfpUOBWoBjdiTS/fHA=";
     };
   };
 
@@ -71,6 +74,9 @@ stdenv.mkDerivation {
     webkitgtk_4_1
     atk
     libsoup_3
+    libpulseaudio
+    onnxruntime
+    onnxruntime-genai
     openssl_3_5
     libayatana-appindicator
     stdenv.cc.cc.lib
