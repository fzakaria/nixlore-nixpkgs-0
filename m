From: "Bailey" <1253385+makesthingsxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aranym: Add unreleased upstream patch for fixing menu flicker
Date: Wed, 21 Oct 2026 01:27:16 +0000
Message-ID: <576627.patch.1a4ed6d3851b@nixpkgs.nixlore.dev>
In-Reply-To: <576627@nixpkgs.nixlore.dev>
References: <576627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576627/commits/1a4ed6d3851b5e07603fb7a9e4fe31ac8cb3ff14
X-GitHub-Login: makesthingsxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aranym/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
index 58ffd92cc258..3eb9615755f7 100644
--- a/pkgs/by-name/ar/aranym/package.nix
+++ b/pkgs/by-name/ar/aranym/package.nix
@@ -3,6 +3,7 @@
   SDL2,
   autoreconfHook,
   fetchFromGitHub,
+  fetchpatch,
   libGLU,
   libx11,
   pkg-config,
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dtcLIA1oC6sPOeGTRmXhMEbuLan9/JWTbQvO5lp3gKo=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-menu-flicker";
+      url = "https://github.com/aranym/aranym/commit/dbead3155c4ca9f26898b597438a6b2497c99136.patch";
+      hash = "sha256-hC8WjQs/NCA1L25ERub6+MmfkOOuYA6aNufskhPXUrc=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
