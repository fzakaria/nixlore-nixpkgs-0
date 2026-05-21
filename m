From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mamba-cpp: fix default paths
Date: Thu, 21 May 2026 19:22:04 +0000
Message-ID: <522767.patch.d12a8c71aa59@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767/commits/d12a8c71aa590db3fbb4f87c0a2c470944c8e058
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mamba-cpp/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
index 539580657d4d..d362aa0941da 100644
--- a/pkgs/by-name/ma/mamba-cpp/package.nix
+++ b/pkgs/by-name/ma/mamba-cpp/package.nix
@@ -4,6 +4,7 @@
   cmake,
   lib,
   libmamba,
+  makeWrapper,
   msgpack-c,
   nlohmann_json,
   python3,
@@ -14,12 +15,19 @@
   versionCheckHook,
   yaml-cpp,
   zstd,
+  # runtime options
+  defaultEnvPath ? "~/.mamba/envs",
+  defaultPkgPath ? "~/.mamba/pkgs",
+  defaultRootPath ? "~/.mamba",
 }:
 stdenv.mkDerivation {
   pname = "mamba-cpp";
   inherit (libmamba) version src;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
 
   buildInputs = [
     bzip2
@@ -43,6 +51,13 @@ stdenv.mkDerivation {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  postInstall = ''
+    wrapProgram $out/bin/mamba \
+      --set-default CONDA_ENVS_PATH '${defaultEnvPath}' \
+      --set-default CONDA_PKGS_DIRS '${defaultPkgPath}' \
+      --set-default MAMBA_ROOT_PREFIX '${defaultRootPath}'
+  '';
+
   __structuredAttrs = true;
   strictDeps = true;
 
