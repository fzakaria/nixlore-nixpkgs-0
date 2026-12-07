From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotrition: remove old custom install phase
Date: Mon, 07 Dec 2026 11:09:27 +0000
Message-ID: <598716.patch.f4d5842ea6c8@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716/commits/f4d5842ea6c8e422d40d7b04c0020fe67388741d
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/10/aotriton/default.nix | 6 ------
 pkgs/development/rocm-modules/7/aotriton/default.nix  | 6 ------
 2 files changed, 12 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/aotriton/default.nix b/pkgs/development/rocm-modules/10/aotriton/default.nix
index 9576d8d2cbfa..76caf074ec2b 100644
--- a/pkgs/development/rocm-modules/10/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/10/aotriton/default.nix
@@ -136,12 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Note: do not run ninja separately, due to the limit of the current build system,
   # ninja install will run the whole build process unconditionally.
   dontBuild = true;
-  # This builds+installs
-  installPhase = ''
-    runHook preInstall
-    ninja install -j$NIX_BUILD_CORES
-    runHook postInstall
-  '';
   # tests are intended to be ran manually as test/ python scripts and need accelerator
   doCheck = false;
   doInstallCheck = false;
diff --git a/pkgs/development/rocm-modules/7/aotriton/default.nix b/pkgs/development/rocm-modules/7/aotriton/default.nix
index 9576d8d2cbfa..76caf074ec2b 100644
--- a/pkgs/development/rocm-modules/7/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/7/aotriton/default.nix
@@ -136,12 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Note: do not run ninja separately, due to the limit of the current build system,
   # ninja install will run the whole build process unconditionally.
   dontBuild = true;
-  # This builds+installs
-  installPhase = ''
-    runHook preInstall
-    ninja install -j$NIX_BUILD_CORES
-    runHook postInstall
-  '';
   # tests are intended to be ran manually as test/ python scripts and need accelerator
   doCheck = false;
   doInstallCheck = false;
