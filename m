From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: Refactor common writing code into writeImageStream
Date: Mon, 20 Oct 2025 17:39:26 +0000
Message-ID: <453923.patch.4eb3915c80a3@nixpkgs.nixlore.dev>
In-Reply-To: <453923@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923/commits/4eb3915c80a331dcc28e9eee47284705949686ba
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the buildLayeredImage and buildNixShellImage functions
duplicated image compression functionality that was used to store the
output of streamLayeredImage and streamNixShellImage.

This patch factors out the common code into a combined function:
writeImageStream.

Doing this also makes it far more practical to customize and override
the behaviour of streamLayeredImage and streamNixShellImage, because
buildLayeredImage and buildNixShellImage formed an opaque wrapping
around the stream functions.

Therefore, this patch adds a recommendation that users replace
buildLayeredImage and buildNixShellImage, and encourages users to write
images by combining one of the stream functions with writeImageStream.

Co-authored-by: commiterate <111539270+commiterate@users.noreply.github.com>
Co-authored-by: Robert Hensing <robert@roberthensing.nl>
---
 .../images/dockertools.section.md             | 89 +++++++++++++++++++
 doc/redirects.json                            | 15 ++++
 pkgs/build-support/docker/default.nix         | 49 ++++++----
 3 files changed, 137 insertions(+), 16 deletions(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 5fcfb5964a80..87fd4f00603c 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -413,6 +413,10 @@ Even though some of the arguments may seem related, they cannot be interchanged.
 You can load the result of this function in Docker with `docker image load`.
 See [](#ex-dockerTools-buildLayeredImage-hello) to see how to do that.
 
+:::{.note}
+To support image stream overrides, use [`streamLayeredImage`](#ssec-pkgs-dockerTools-streamLayeredImage) with [`writeImageStream`](#ssec-pkgs-dockerTools-writeImageStream).
+:::
+
 ### Examples {#ssec-pkgs-dockerTools-buildLayeredImage-examples}
 
 :::{.example #ex-dockerTools-buildLayeredImage-hello}
@@ -1381,6 +1385,10 @@ Basically, `buildNixShellImage` runs the script created by `streamNixShellImage`
 
 `buildNixShellImage` supports the same options as `streamNixShellImage`, see [`streamNixShellImage`](#ssec-pkgs-dockerTools-streamNixShellImage) for details.
 
+:::{.note}
+To support image stream overrides, use [`streamNixShellImage`](#ssec-pkgs-dockerTools-streamNixShellImage) with [`writeImageStream`](#ssec-pkgs-dockerTools-writeImageStream).
+:::
+
 []{#ssec-pkgs-dockerTools-buildNixShellImage-example}
 ### Examples {#ssec-pkgs-dockerTools-buildNixShellImage-examples}
 
@@ -1516,6 +1524,87 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
 
   _Default value:_ `null`.
 
+## writeImageStream {#ssec-pkgs-dockerTools-writeImageStream}
+
+`writeImageStream` takes an executable that outputs an image stream (e.g. `streamLayeredImage`, `streamNixShellImage`) and writes a Docker-compatible repository tarball with optional compression.
+
+While helper functions are available that both configure the image and write it out, these do not support configuration overrides, so it may be preferable to use `writeImageStream` at the boundary of your expressions, while working with streaming derivations internally.
+
+This way, you have more opportunities to override the image configurations.
+
+### Inputs {#ssec-pkgs-dockerTools-writeImageStream-inputs}
+
+`stream` (Path)
+
+: Path to the executable that outputs an image stream.
+
+`compressor` (String; _optional_)
+
+: Selects the algorithm used to compress the image.
+
+  _Default value:_ `"gz"`.\
+  _Possible values:_ `"none"`, `"gz"`, `"zstd"`.
+
+`meta` (Attribute Set)
+
+: The `meta` attribute of the resulting derivation, as in `stdenv.mkDerivation`. Accepts `description`, `maintainers` and any other `meta` attributes.
+
+### Passthru outputs {#ssec-pkgs-dockerTools-writeImageStream-passthru-outputs}
+
+`writeImageStream` also defines its own [`passthru`](#chap-passthru) attributes:
+
+`stream` (Derivation)
+
+: Path to the executable that outputs an image stream.
+
+`imageTag` (String)
+
+: The tag of the generated image from the input image stream.
+  This is useful if no tag was specified in the attributes of the argument to the function, because an automatic tag will be used instead.
+  `imageTag` allows you to retrieve the value of the tag used in this case.
+
+### Examples {#ssec-pkgs-dockerTools-writeImageStream-examples}
+
+:::{.example #ex-dockerTools-writeImageStream-streamNixShellImage}
+# Writing a Nix shell image stream
+
+Without image stream attribute overrides.
+
+```nix
+{
+  dockerTools,
+  hello,
+}:
+dockerTools.writeImageStream {
+  stream = dockerTools.streamNixShellImage {
+    drv = hello;
+  };
+}
+```
+
+With image stream attribute overrides.
+
+```nix
+{
+  lib,
+  stdenv,
+  dockerTools,
+  hello,
+}:
+dockerTools.writeImageStream {
+  stream =
+    (dockerTools.streamNixShellImage {
+      drv = hello;
+    }).override
+      (prev: {
+        config = prev.config // {
+          Env = prev.config.Env ++ [ "LD_LIBRARY_PATH=${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" ];
+        };
+      });
+}
+```
+:::
+
 ### Examples {#ssec-pkgs-dockerTools-streamNixShellImage-examples}
 
 :::{.example #ex-dockerTools-streamNixShellImage-hello}
diff --git a/doc/redirects.json b/doc/redirects.json
index d1e475fa4aa0..2c275a2bc5f8 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -114,6 +114,9 @@
   "ex-build-helpers-extendMkDerivation-transformDrv-wrapper": [
     "index.html#ex-build-helpers-extendMkDerivation-transformDrv-wrapper"
   ],
+  "ex-dockerTools-writeImageStream-streamNixShellImage": [
+    "index.html#ex-dockerTools-writeImageStream-streamNixShellImage"
+  ],
   "ex-first-package-go": [
     "index.html#ex-first-package-go"
   ],
@@ -903,6 +906,18 @@
   "ssec-cosmic-settings-fallback": [
     "index.html#ssec-cosmic-settings-fallback"
   ],
+  "ssec-pkgs-dockerTools-writeImageStream": [
+    "index.html#ssec-pkgs-dockerTools-writeImageStream"
+  ],
+  "ssec-pkgs-dockerTools-writeImageStream-examples": [
+    "index.html#ssec-pkgs-dockerTools-writeImageStream-examples"
+  ],
+  "ssec-pkgs-dockerTools-writeImageStream-inputs": [
+    "index.html#ssec-pkgs-dockerTools-writeImageStream-inputs"
+  ],
+  "ssec-pkgs-dockerTools-writeImageStream-passthru-outputs": [
+    "index.html#ssec-pkgs-dockerTools-writeImageStream-passthru-outputs"
+  ],
   "ssec-stdenv-dependencies": [
     "index.html#ssec-stdenv-dependencies"
   ],
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 6e61677350fe..dec704d68513 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -575,6 +575,10 @@ rec {
       '';
     };
 
+  # Wrapper around `streamLayeredImage` to build an image from the result.
+  #
+  # To support image stream overrides, use `streamLayeredImage` with
+  # `writeImageStream` instead.
   buildLayeredImage = lib.makeOverridable (
     {
       name,
@@ -582,24 +586,15 @@ rec {
       meta ? { },
       ...
     }@args:
-    let
+    writeImageStream {
+      inherit compressor meta name;
       stream = streamLayeredImage (
         removeAttrs args [
           "compressor"
           "meta"
         ]
       );
-      compress = compressorForImage compressor name;
-    in
-    runCommand "${baseNameOf name}.tar${compress.ext}" {
-      inherit (stream) imageName;
-      passthru = stream.passthru // {
-        inherit (stream) imageTag;
-        inherit stream;
-      };
-      nativeBuildInputs = compress.nativeInputs;
-      inherit meta;
-    } "${stream} | ${compress.compress} > $out"
+    }
   );
 
   # 1. extract the base image
@@ -1428,6 +1423,9 @@ rec {
 
   # Wrapper around `streamNixShellImage` to build an image from the result.
   #
+  # To support image stream overrides, use `streamNixShellImage` with
+  # `writeImageStream` instead.
+  #
   # Docs: doc/build-helpers/images/dockertools.section.md
   # Tests: nixos/tests/docker-tools-nix-shell.nix
   buildNixShellImage =
@@ -1436,13 +1434,32 @@ rec {
       compressor ? "gz",
       ...
     }@args:
-    let
+    writeImageStream {
+      inherit compressor;
+      name = drv.name;
       stream = streamNixShellImage (removeAttrs args [ "compressor" ]);
-      compress = compressorForImage compressor drv.name;
+    };
+
+  # Writes out an image tarball stream with optional compression.
+  #
+  # Docs: doc/build-helpers/images/dockertools.section.md
+  writeImageStream =
+    {
+      name,
+      stream,
+      compressor ? "gz",
+      meta ? { },
+    }:
+    let
+      compress = compressorForImage compressor stream.name;
     in
-    runCommand "${drv.name}-env.tar${compress.ext}" {
+    runCommand "${baseNameOf name}.tar${compress.ext}" {
       inherit (stream) imageName;
-      passthru = { inherit (stream) imageTag; };
+      passthru = stream.passthru // {
+        inherit (stream) imageTag;
+        inherit stream;
+      };
       nativeBuildInputs = compress.nativeInputs;
+      inherit meta;
     } "${stream} | ${compress.compress} > $out";
 }
