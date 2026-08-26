From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yutto: 2.2.0 -> 2.3.0
Date: Wed, 26 Aug 2026 14:20:16 +0000
Message-ID: <556743.patch.ba48d59b114d@nixpkgs.nixlore.dev>
In-Reply-To: <556743@nixpkgs.nixlore.dev>
References: <556743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556743/commits/ba48d59b114dbcedc9cf9a413ef4c5b6ff08c60e
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yutto/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
index d030bd35a467..d22191ee9366 100644
--- a/pkgs/by-name/yu/yutto/package.nix
+++ b/pkgs/by-name/yu/yutto/package.nix
@@ -2,12 +2,13 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  rustPlatform,
   ffmpeg,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "yutto";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   pythonRelaxDeps = true;
@@ -16,10 +17,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "yutto-dev";
     repo = "yutto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5p0/a7cwmXqQVQP90cgwWHFpFaT+YDGDFbN+EGH89CA=";
+    hash = "sha256-1k4VqnOKozlPrSebVp0vdaJI/Ra+v7akV6zLZMYMJ88=";
   };
 
-  build-system = with python3Packages; [ uv-build ];
+  cargoRoot = "rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-9KJlEaOLKVNTz+OsiX3p7Bbv1wFzoi6UaLKksrXMbdw=";
+  };
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
 
   dependencies =
     with python3Packages;
@@ -32,6 +48,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pydantic
       returns
       segno
+      websockets
     ]
     ++ (with httpx.optional-dependencies; http2 ++ socks);
 
