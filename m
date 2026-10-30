From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osrm-backend: Fix build with gcc 16
Date: Fri, 30 Oct 2026 16:13:30 +0000
Message-ID: <581038.patch.f7bfb4a07aa3@nixpkgs.nixlore.dev>
In-Reply-To: <581038@nixpkgs.nixlore.dev>
References: <581038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581038/commits/f7bfb4a07aa361aa45317708a85be508cbc5ad63
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osrm-backend/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index cc49ba975216..4537d809875d 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   bzip2,
@@ -29,6 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DV0oy++PrOwbybFEFRWnNxGfYshgsqDaHrHuVoTlIXE=";
   };
 
+  patches = [
+    # Fix compilation with gcc 16
+    # https://github.com/Project-OSRM/osrm-backend/issues/7588
+    (fetchpatch {
+      url = "https://github.com/Project-OSRM/osrm-backend/commit/ada63647a7de9715a63a07e0840cf15aa2dc2944.patch";
+      hash = "sha256-N0NaDQwR689YEYlLeSByM16QyJ7OIpmu2ky+WI6gWSs=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
