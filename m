From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprlock: fix compatibility with hyprgraphics 0.8.0
Date: Mon, 07 Dec 2026 20:33:32 +0000
Message-ID: <598915.patch.8ac61f5f31cb@nixpkgs.nixlore.dev>
In-Reply-To: <598915@nixpkgs.nixlore.dev>
References: <598915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598915/commits/8ac61f5f31cb0714ae7c424a74989ec642fb5491
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/hy/hyprlock/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index 8837bde1151a..ea28cbb525e5 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -2,6 +2,7 @@
   lib,
   gcc16Stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   libxkbcommon,
@@ -30,6 +31,19 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-P8pBEk0fKsYlWfYe/Qrt1ovGa5fPSFlqRPn2D3nMV6w=";
   };
 
+  patches = [
+    # Fix compatibility with hyprgraphics 0.8.0.
+    (fetchpatch {
+      name = "hyprgraphics-0.8.0-compatibility.patch";
+      url = "https://github.com/hyprwm/hyprlock/commit/5a8cc099d6aa.patch";
+      hash = "sha256-b8fm8sy6BbsDVKN4Wj+0koVS3et2J4e/UqMw8XKoPR8=";
+      includes = [
+        "src/defines.hpp"
+        "src/renderer/AsyncResourceManager.hpp"
+      ];
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
