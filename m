From: "alliumm" <33610620+alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wt: add required libraries to RPATH
Date: Sat, 18 Jul 2026 13:33:06 +0000
Message-ID: <543233.patch.27c10d856bb8@nixpkgs.nixlore.dev>
In-Reply-To: <543233@nixpkgs.nixlore.dev>
References: <543233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543233/commits/27c10d856bb802ad98762f6375419035c799f0a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38588c8b775591f959ec5818bd17382a5bd9ba72)
---
 pkgs/development/libraries/wt/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index 165a36622948..d6548286456b 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -18,6 +18,8 @@
   openssl,
   harfbuzz,
   icu,
+  libice,
+  libsm,
 }:
 
 let
@@ -57,6 +59,12 @@ let
 
       dontWrapQtApps = true;
       cmakeFlags = [
+        "-DCMAKE_INSTALL_RPATH=${
+          lib.makeLibraryPath [
+            libice
+            libsm
+          ]
+        }"
         "-DWT_CPP_11_MODE=-std=c++11"
         "--no-warn-unused-cli"
       ]
