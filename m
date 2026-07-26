From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-rs: fix cross compilation
Date: Sun, 26 Jul 2026 19:13:20 +0000
Message-ID: <546037.patch.24d835386865@nixpkgs.nixlore.dev>
In-Reply-To: <546037@nixpkgs.nixlore.dev>
References: <546037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546037/commits/24d83538686590a159ceb83c266997c5611355fd
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.gst_all_1.gst-plugins-rs`.

`jq` is used at build time, so place it in nativeBuildInputs. Otherwise
we invoke a version which only runs on the hostPlatform, instead of the
buildPlatform
---
 pkgs/development/libraries/gstreamer/rs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 01beb2532886..d67acf4416cb 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -234,7 +234,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postConfigure = ''
     meson introspect . --buildoptions | \
-      ${lib.getExe jq} -r 'map(select(.description | test("Build .+ plugin")) | .name | select(. != "validate")) | sort | .[]' \
+      jq -r 'map(select(.description | test("Build .+ plugin")) | .name | select(. != "validate")) | sort | .[]' \
       > valid-plugin-names.txt
     echo "checking for consistency between validPlugins and meson_options.txt"
     diff -u ${validPluginFile} valid-plugin-names.txt
@@ -261,6 +261,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     cargo
     cargo-c
+    jq
     nasm
     validatePkgConfig
   ]
