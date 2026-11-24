From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrct2: fix build with CMake 4.5
Date: Tue, 24 Nov 2026 00:16:14 +0000
Message-ID: <592340.patch.3028fe6a009e@nixpkgs.nixlore.dev>
In-Reply-To: <592340@nixpkgs.nixlore.dev>
References: <592340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592340/commits/3028fe6a009efc0e780a20b4cbd89df3e5c4efdb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openrct2/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 43415e643088..f75fa94b9548 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  fetchpatch,
   SDL2,
   cmake,
   curl,
@@ -49,6 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pGBxQh4T0+zAj7ju8cP55HxW7wGpl5wyalf66VcIDxA=";
   };
 
+  patches = [
+    # CMake 4.5 rejects the extra arguments to install(CODE)
+    (fetchpatch {
+      name = "remove-unused-bundle-install-parameters.patch";
+      url = "https://github.com/OpenRCT2/OpenRCT2/commit/8b5cd8b35c26231afb86b59821381ac87acb12c8.patch";
+      hash = "sha256-xrH3sSXxWt3HSSRQHxeljUOONrxqvHvPyaJHi5ITDzg=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # MACOS_BUNDLE (to build a .APP) is tied to MACOS_USE_DEPENDENCIES by default.
     # Decouple the two variables so that we can use resources downloaded from Nix.
