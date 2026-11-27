From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] koboldcpp: 1.124 -> 1.125.1
Date: Fri, 27 Nov 2026 21:00:47 +0000
Message-ID: <594339.patch.3e6c32f32de6@nixpkgs.nixlore.dev>
In-Reply-To: <594339@nixpkgs.nixlore.dev>
References: <594339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594339/commits/3e6c32f32de64aedbc89847e795602978cd4f8b7
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LostRuins/koboldcpp/releases/tag/v1.125.1
Diff: https://github.com/LostRuins/koboldcpp/compare/v1.124...v1.125.1
---
 .../ko/koboldcpp/nixos-runtime-paths.patch     |  2 +-
 pkgs/by-name/ko/koboldcpp/package.nix          | 18 +++++++++++++++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch b/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
index dab63977f70b..94cf121dc18e 100644
--- a/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
+++ b/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
@@ -1,6 +1,6 @@
 --- a/koboldcpp.py
 +++ b/koboldcpp.py
-@@ -5080,8 +5080,7 @@
+@@ -6064,8 +6064,7 @@
 -        if os.name == "posix" and "DISPLAY" in os.environ:  # UNIX-like systems
 +        if sys.platform == "linux" and (os.environ.get("DISPLAY") or os.environ.get("WAYLAND_DISPLAY")):
              clean_env = os.environ.copy()
diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 0b4db4d3afd5..0c06054d4797 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -143,6 +143,15 @@ let
 
   builtLibraries = if metalSupport then lib.remove "koboldcpp_failsafe" libraries else libraries;
 
+  # Linux splits CPU and Vulkan backends from the shared model code
+  sharedLibraries = lib.optionals stdenv.hostPlatform.isLinux (
+    [ "koboldcpp_common" ]
+    ++ lib.optionals vulkanSupport [ "koboldcpp_vulkan_shaders" ]
+    ++ lib.optionals (vulkanSupport && stdenv.hostPlatform.isx86) [
+      "koboldcpp_vulkan_noext_shaders"
+    ]
+  );
+
   allBackendLibraries = [
     "koboldcpp_default"
     "koboldcpp_failsafe"
@@ -161,13 +170,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.124";
+  version = "1.125.1";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fkr+932D9nehpikiFi04lgiAqbyllnx0qKmieazzJHw=";
+    hash = "sha256-NG39WXu7KwXamM4BzQ+Jx1oYbNt8P9kbVZMwXpIK4Pg=";
   };
 
   __structuredAttrs = true;
@@ -233,6 +242,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cudaPackages.libcublas
       cudaPackages.cuda_cudart
       cudaPackages.cccl
+      (lib.getOutput "include" cudaPackages.cuda_nvml_dev)
     ]
     ++ lib.optionals rocmSupport ([ rocmPackages.clr ] ++ rocmBlasInputs)
     ++ lib.optionals vulkanSupport [
@@ -314,7 +324,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
       install -Dm755 koboldcpp.py "$installDir/koboldcpp"
       install -m644 kcpp_src/json_to_gbnf.py kcpp_agent.py -t "$installDir"
-      install -Dm755 ${lib.escapeShellArgs (map (library: "${library}.so") builtLibraries)} "$installDir"
+      install -Dm755 ${
+        lib.escapeShellArgs (map (library: "${library}.so") (builtLibraries ++ sharedLibraries))
+      } "$installDir"
       cp -r --no-preserve=mode embd_res kcpp_adapters -t "$installDir"
     ''
 
