From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wgpu-py: 0.27.0 -> 0.28.1
Date: Thu, 11 Dec 2025 00:02:21 +0000
Message-ID: <469750.patch.8b635724f66a@nixpkgs.nixlore.dev>
In-Reply-To: <469750@nixpkgs.nixlore.dev>
References: <469750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469750/commits/8b635724f66a676cfe8141db3f81abd3e7b5a255
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/pygfx/wgpu-py/blob/main/CHANGELOG.md#v0280---10-11-2025
https://github.com/pygfx/wgpu-py/blob/main/CHANGELOG.md#v0281---14-11-2025
---
 pkgs/development/python-modules/wgpu-py/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
index 93b55c8d8f69..008b493a220c 100644
--- a/pkgs/development/python-modules/wgpu-py/default.nix
+++ b/pkgs/development/python-modules/wgpu-py/default.nix
@@ -39,14 +39,14 @@
 }:
 buildPythonPackage rec {
   pname = "wgpu-py";
-  version = "0.27.0";
+  version = "0.28.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "wgpu-py";
     tag = "v${version}";
-    hash = "sha256-PCZaPG2e6KpV6NDYrnsZIb/rO0/su/dA65s85+/V0HY=";
+    hash = "sha256-91L0rXaMYtDztk9aJQhWDWa8sG+MHQ4sPyidzZmK+ZI=";
   };
 
   postPatch =
@@ -59,10 +59,12 @@ buildPythonPackage rec {
         --replace-fail '[tool.hatch.build.targets.wheel.hooks.custom]' "" \
         --replace-fail 'path = "tools/hatch_build.py"' ""
     ''
-    # Skip the compute_textures / astronauts example during testing, as it uses `imageio` to
+    # Skip the compute_textures example during testing, as it uses `imageio` to
     # retrieve an image of an astronaut, which touches the network.
+    # Additionally skip the imgui_backend_sea and imgui_basic_example examples during testing,
+    # as they depend on imgui_bundle which has not been packaged for nixpkgs.
     + ''
-      substituteInPlace examples/compute_textures.py \
+      substituteInPlace examples/{compute_textures.py,imgui_backend_sea.py,imgui_basic_example.py} \
         --replace-fail 'import wgpu' 'import wgpu # run_example = false'
     '';
 
@@ -79,6 +81,8 @@ buildPythonPackage rec {
     [
       cffi
       sniffio
+      # https://github.com/pygfx/wgpu-py/blob/ff8db1772f7f94bf2a3e82989f5d296d2ddbb923/pyproject.toml#L16
+      (rendercanvas.overrideAttrs { doInstallCheck = false; })
     ]
     # Required only on darwin
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
