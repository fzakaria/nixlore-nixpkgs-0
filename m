From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] spatialite-gui: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:44 +0000
Message-ID: <600706.patch.55c9a924ded6@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/55c9a924ded658949aa5a6fc9751d52a16129d52
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spatialite-gui/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sp/spatialite-gui/package.nix b/pkgs/by-name/sp/spatialite-gui/package.nix
index 9a74ecc00beb..195623fdb416 100644
--- a/pkgs/by-name/sp/spatialite-gui/package.nix
+++ b/pkgs/by-name/sp/spatialite-gui/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ukjZbfGM68P/I/aXlyB64VgszmL0WWtpuuMAyjwj2zM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libpq.pg_config
     pkg-config
@@ -62,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  configureFlags = [
+    "--with-geosconfig=${lib.getExe' (lib.getDev geos) "geos-config"}"
+    "--with-wxconfig=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
+  ];
+
   enableParallelBuilding = true;
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
