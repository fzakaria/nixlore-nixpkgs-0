From: "Han" <89295788+Airzh1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asusctl: add driver runpath to rog-control-center
Date: Wed, 11 Nov 2026 15:47:37 +0000
Message-ID: <586781.patch.1be1ae77b166@nixpkgs.nixlore.dev>
In-Reply-To: <586781@nixpkgs.nixlore.dev>
References: <586781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586781/commits/1be1ae77b166cf0b77c193eb4bfb391fda5034df
X-GitHub-Login: Airzh1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rog-control-center dlopen()s libnvidia-ml.so.1 (via nvml-wrapper) to read
the dGPU temperature and usage because the NVIDIA driver exposes no hwmon
node. The binary had no runpath to the driver library directory, so the
load failed silently and both values were shown as N/A.

Assisted-by: Claude Code (Claude Fable 5, Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/as/asusctl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 2959726ad436..2e397702878d 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -16,6 +16,7 @@
   glibc,
   udevCheckHook,
   gettext,
+  addDriverRunpath,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asusctl";
@@ -63,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
     udevCheckHook
     gettext
+    addDriverRunpath
   ];
 
   buildInputs = [
@@ -100,6 +102,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --add-needed ${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0
   '';
 
+  # NVIDIA's kernel modules register no hwmon device, so rog-control-center
+  # dlopen()s libnvidia-ml.so.1 to read the dGPU temperature and usage
+  postFixup = ''
+    addDriverRunpath $out/bin/rog-control-center
+  '';
+
   meta = {
     description = "Control daemon, CLI tools, and a collection of crates for interacting with ASUS ROG laptops";
     homepage = "https://github.com/OpenGamingCollective/asusctl";
