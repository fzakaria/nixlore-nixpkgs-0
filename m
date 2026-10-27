From: "Anamitra Saha" <anamitra@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert mamba-cpp commit d12a8c7 that broke micromamba
Date: Tue, 27 Oct 2026 22:44:56 +0000
Message-ID: <579828.patch.0b47bd88a148@nixpkgs.nixlore.dev>
In-Reply-To: <579828@nixpkgs.nixlore.dev>
References: <579828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579828/commits/0b47bd88a1480fb5d6bb39f911589c3a743e749a
X-GitHub-Login: onnyyonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Micromamba does not activate if the binary is renamed to something other than "mamba" or "micromamba". Due to commit d12a8c7, the binary becomes "mamba-wrapped" which breaks micromamba.
---
 pkgs/by-name/ma/mamba-cpp/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
index d362aa0941da..539580657d4d 100644
--- a/pkgs/by-name/ma/mamba-cpp/package.nix
+++ b/pkgs/by-name/ma/mamba-cpp/package.nix
@@ -4,7 +4,6 @@
   cmake,
   lib,
   libmamba,
-  makeWrapper,
   msgpack-c,
   nlohmann_json,
   python3,
@@ -15,19 +14,12 @@
   versionCheckHook,
   yaml-cpp,
   zstd,
-  # runtime options
-  defaultEnvPath ? "~/.mamba/envs",
-  defaultPkgPath ? "~/.mamba/pkgs",
-  defaultRootPath ? "~/.mamba",
 }:
 stdenv.mkDerivation {
   pname = "mamba-cpp";
   inherit (libmamba) version src;
 
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = [
     bzip2
@@ -51,13 +43,6 @@ stdenv.mkDerivation {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  postInstall = ''
-    wrapProgram $out/bin/mamba \
-      --set-default CONDA_ENVS_PATH '${defaultEnvPath}' \
-      --set-default CONDA_PKGS_DIRS '${defaultPkgPath}' \
-      --set-default MAMBA_ROOT_PREFIX '${defaultRootPath}'
-  '';
-
   __structuredAttrs = true;
   strictDeps = true;
 
