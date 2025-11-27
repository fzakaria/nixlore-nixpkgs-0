From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imv: apply upstream patch to fix Wayland segfault
Date: Thu, 27 Nov 2025 19:28:43 +0000
Message-ID: <465715.patch.acfc6d897954@nixpkgs.nixlore.dev>
In-Reply-To: <465715@nixpkgs.nixlore.dev>
References: <465715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465715/commits/acfc6d897954eeb1723695ef104ca0ea869ee5ee
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imv/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 578f9b074d49..67da6d6d694f 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -42,6 +42,7 @@
   libwebp,
   qoi,
   wayland-scanner,
+  fetchpatch,
 }:
 
 let
@@ -102,6 +103,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sOlWSv1GqdYzooTvcJjXxJI3pwWWJnlUpbGZgUAFYm0=";
   };
 
+  patches = [
+    # Fixes Wayland SIGSEGV (https://todo.sr.ht/~exec64/imv/80); remove after next release
+    (fetchpatch {
+      url = "https://git.sr.ht/~exec64/imv/commit/2dc80ccc64b6e1a315c6c2a06c26fc0138db3a13.patch";
+      hash = "sha256-EjnKwJ9bM+VyUPGuy2YHPWleLmQ/DGHHjY/QmnfRpQ4=";
+    })
+  ];
+
   mesonFlags = [
     "-Dwindows=${withWindowSystem}"
     "-Dtest=enabled"
