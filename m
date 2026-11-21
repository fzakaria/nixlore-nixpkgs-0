From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noctalia: backport fix for tomlplusplus 3.5.0
Date: Sat, 21 Nov 2026 17:06:18 +0000
Message-ID: <591380.patch.0cb937470e9c@nixpkgs.nixlore.dev>
In-Reply-To: <591380@nixpkgs.nixlore.dev>
References: <591380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591380/commits/0cb937470e9c8ac67ae58c38c26fb5ba5463f57a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/noctalia-dev/noctalia/pull/5507

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/no/noctalia/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 04dc046635c2..937d9c293dfa 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
 
   # build
@@ -67,6 +68,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3Bt4df3TM7shQGxQbSDBjYk74oemNvRl4KT3DmLZGF4=";
   };
 
+  patches = [
+    # See https://github.com/noctalia-dev/noctalia/pull/5507
+    (fetchpatch2 {
+      name = "noctalia-tomlplusplus-3.5.0-compat.patch";
+      url = "https://github.com/noctalia-dev/noctalia/commit/3f790cf06ebc93284e571f43100e07cef3c8af0f.diff?full_index=1";
+      hash = "sha256-9kbqfImN5//uZGLCSQbyqxzBmUV2i1wKDdCl6EERFms=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
