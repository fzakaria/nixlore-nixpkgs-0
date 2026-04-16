From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] paps: update fmt
Date: Thu, 16 Apr 2026 19:11:08 +0000
Message-ID: <510690.patch.bdacac27a0ae@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/bdacac27a0aea9fcecb5696b5c7b130a558b2c59
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paps/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paps/package.nix b/pkgs/by-name/pa/paps/package.nix
index 140bee6b6f44..da807de9384d 100644
--- a/pkgs/by-name/pa/paps/package.nix
+++ b/pkgs/by-name/pa/paps/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   pkg-config,
-  fmt_11,
+  fmt,
   glib,
   pango,
   versionCheckHook,
@@ -30,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
       name = "fix-g_utf8_next_char-cast";
       hash = "sha256-fedkyjd8cGFUuUQCbGii7wfMCmK6vye/1/vHWuJiJI4=";
     })
+    # remove when 0.8.1 is released
+    (fetchpatch {
+      url = "https://github.com/dov/paps/commit/a26a20d7ca3feb08476a8a19fd97c3ececcc1e2e.patch";
+      name = "fix-deprecated-fmt-localtime";
+      hash = "sha256-LSuu81paUo9jBEanRS3nUHt8eq11ALCiZXdPKias9Pc=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -38,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    fmt_11
+    fmt
     glib
     pango
   ];
