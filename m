From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] microcad: 0.5.0 -> 0.5.1
Date: Sat, 12 Sep 2026 07:06:08 +0000
Message-ID: <562497.patch.814df0aa9354@nixpkgs.nixlore.dev>
In-Reply-To: <562497@nixpkgs.nixlore.dev>
References: <562497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562497/commits/814df0aa935401078acf5011c98015aa8b027dd7
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcad/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
index d772e1b81630..fcaab9f7cb93 100644
--- a/pkgs/by-name/mi/microcad/package.nix
+++ b/pkgs/by-name/mi/microcad/package.nix
@@ -3,30 +3,22 @@
   stdenv,
   fetchFromCodeberg,
   rustPlatform,
-  pkg-config,
   wayland,
-  cmake,
-  ninja,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microcad";
-  version = "0.5.0";
+  version = "0.5.1";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "microcad";
     repo = "microcad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2164ynL01cLv5/D1FkcZpuBXTHPMjbpeaPPEZpmrSso=";
+    hash = "sha256-v4cvt2IjkJkp4VKZ8w/2m5tOOfYXjPxq1y6vxNwOtDA=";
   };
 
-  cargoHash = "sha256-OwPAl8LirPQEQ8ytx/+9OnrdbUagLA25mGMw1z/L6V0=";
+  cargoHash = "sha256-arPCdWRdPju5AfxH8u1td8V7hrzWSCfIDnJ2JsCW00w=";
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ wayland ];
   cargoBuildFlags = [
     "-p"
@@ -37,11 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "microcad-lsp"
   ];
 
-  dontUseCmakeConfigure = true;
-  dontUseNinjaBuild = true;
-  dontUseNinjaInstall = true;
-  dontUseNinjaCheck = true;
-
   meta = {
     description = "Description language for modeling parameterizable geometric objects";
     homepage = "https://microcad.xyz";
