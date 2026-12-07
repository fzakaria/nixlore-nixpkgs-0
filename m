From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/docker: enable strictDeps, enable structuredAttrs
Date: Mon, 07 Dec 2026 14:05:18 +0000
Message-ID: <598776.patch.275d98bcc5d2@nixpkgs.nixlore.dev>
In-Reply-To: <598776@nixpkgs.nixlore.dev>
References: <598776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598776/commits/275d98bcc5d2b33f346df6a59263d4af34035893
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/auto-layer.nix      |  1 +
 pkgs/build-support/docker/default.nix         | 91 ++++++++++++++-----
 pkgs/build-support/docker/examples.nix        |  7 +-
 pkgs/build-support/docker/make-layers.nix     |  1 +
 .../docker/nix-prefetch-docker.nix            |  4 +
 pkgs/build-support/docker/tarsum.nix          |  5 +-
 6 files changed, 82 insertions(+), 27 deletions(-)

diff --git a/pkgs/build-support/docker/auto-layer.nix b/pkgs/build-support/docker/auto-layer.nix
index c432923899f1..e9f7dbfeba8c 100644
--- a/pkgs/build-support/docker/auto-layer.nix
+++ b/pkgs/build-support/docker/auto-layer.nix
@@ -17,6 +17,7 @@
 runCommand "layers.json"
   {
     __structuredAttrs = true;
+    strictDeps = true;
     exportReferencesGraph.graph = closureRoots;
     inherit fromImage maxLayers;
     nativeBuildInputs = [
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index d906ba5334af..074791cd94aa 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -164,10 +164,12 @@ let
           outputHashMode = "flat";
 
           nativeBuildInputs = [ skopeo ];
-          SSL_CERT_FILE = "${cacert.out}/etc/ssl/certs/ca-bundle.crt";
+          env.SSL_CERT_FILE = "${cacert.out}/etc/ssl/certs/ca-bundle.crt";
 
           sourceURL = "docker://${imageName}@${imageDigest}";
           destNameTag = "${finalImageName}:${finalImageTag}";
+          strictDeps = true;
+          __structuredAttrs = true;
         }
         ''
           skopeo \
@@ -195,6 +197,8 @@ let
     runCommand "merge-drvs"
       {
         inherit derivations onlyDeps;
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         if [[ -n "$onlyDeps" ]]; then
@@ -274,6 +278,9 @@ let
             rsync
             jq
           ];
+
+          strictDeps = true;
+          __structuredAttrs = true;
         }
         ''
           mkdir disk
@@ -427,19 +434,27 @@ let
     runCommand "docker-layer-${name}"
       {
         inherit baseJson extraCommands;
-        contents = copyToRoot;
+        contentsList =
+          if copyToRoot == null then
+            null
+          else if builtins.isList copyToRoot then
+            copyToRoot
+          else
+            [ copyToRoot ];
         nativeBuildInputs = [
           jshon
           rsync
           tarsum
         ]
         ++ nativeBuildInputs;
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         mkdir layer
-        if [[ -n "$contents" ]]; then
+        if [[ -v contentsList ]]; then
           echo "Adding contents..."
-          for item in $contents; do
+          for item in "''${contentsList[@]}"; do
             echo "Adding $item"
             rsync -a${if keepContentsDirlinks then "K" else "k"} --chown=0:0 $item/ layer/
           done
@@ -591,6 +606,8 @@ let
       };
       nativeBuildInputs = compress.nativeInputs;
       inherit meta;
+      strictDeps = true;
+      __structuredAttrs = true;
     } "${stream} | ${compress.compress} > $out"
   );
 
@@ -674,6 +691,8 @@ let
               {
                 nativeBuildInputs = [ jq ];
                 preferLocalBuild = true;
+                strictDeps = true;
+                __structuredAttrs = true;
               }
               ''
                 jq ".created = \"$(TZ=utc date --iso-8601="seconds")\"" ${pure} > $out
@@ -741,6 +760,8 @@ let
                   lib.strings.splitString "-" (baseNameOf (builtins.unsafeDiscardStringContext result.outPath))
                 );
             inherit meta;
+            strictDeps = true;
+            __structuredAttrs = true;
           }
           ''
             ${lib.optionalString (tag == null) ''
@@ -907,6 +928,8 @@ let
         ++ compressors.none.nativeInputs
         ++ compressors.gz.nativeInputs
         ++ compressors.zstd.nativeInputs;
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         mkdir image inputs
@@ -914,7 +937,7 @@ let
         repos=()
         manifests=()
         last_image_mime="application/gzip"
-        for item in $images; do
+        for item in "''${images[@]}"; do
           name=$(basename $item)
           mkdir inputs/$name
 
@@ -960,28 +983,46 @@ let
 
   # This provides a /usr/bin/env, for shell scripts using the
   # "#!/usr/bin/env executable" shebang.
-  usrBinEnv = runCommand "usr-bin-env" { } ''
-    mkdir -p $out/usr/bin
-    ln -s ${lib.getExe' coreutils "env"} $out/usr/bin
-  '';
+  usrBinEnv =
+    runCommand "usr-bin-env"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out/usr/bin
+        ln -s ${lib.getExe' coreutils "env"} $out/usr/bin
+      '';
 
   # This provides /bin/sh, pointing to bash (interactive).
   # The use of bash (interactive) here is intentional to support cases like `docker run -it <image_name>`, so keep these use cases in mind if making any changes to how this works.
-  binSh = runCommand "bin-sh" { } ''
-    mkdir -p $out/bin
-    ln -s ${lib.getExe bash} $out/bin/sh
-  '';
+  binSh =
+    runCommand "bin-sh"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out/bin
+        ln -s ${lib.getExe bash} $out/bin/sh
+      '';
 
   # This provides the ca bundle in common locations
-  caCertificates = runCommand "ca-certificates" { } ''
-    mkdir -p $out/etc/ssl/certs $out/etc/pki/tls/certs
-    # Old NixOS compatibility.
-    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/ssl/certs/ca-bundle.crt
-    # NixOS canonical location + Debian/Ubuntu/Arch/Gentoo compatibility.
-    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/ssl/certs/ca-certificates.crt
-    # CentOS/Fedora compatibility.
-    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/pki/tls/certs/ca-bundle.crt
-  '';
+  caCertificates =
+    runCommand "ca-certificates"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out/etc/ssl/certs $out/etc/pki/tls/certs
+        # Old NixOS compatibility.
+        ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/ssl/certs/ca-bundle.crt
+        # NixOS canonical location + Debian/Ubuntu/Arch/Gentoo compatibility.
+        ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/ssl/certs/ca-certificates.crt
+        # CentOS/Fedora compatibility.
+        ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/etc/pki/tls/certs/ca-bundle.crt
+      '';
 
   # Build an image and populate its nix database with the provided
   # contents. The main purpose is to be able to use nix commands in
@@ -1174,6 +1215,8 @@ let
                   lib.strings.splitString "-" (baseNameOf (builtins.unsafeDiscardStringContext conf.outPath))
                 );
             nativeBuildInputs = [ jq ];
+            strictDeps = true;
+            __structuredAttrs = true;
           }
           ''
             ${
@@ -1245,6 +1288,8 @@ let
             };
             nativeBuildInputs = [ pkgsBuildBuild.makeWrapper ];
             inherit meta;
+            strictDeps = true;
+            __structuredAttrs = true;
           }
           ''
             makeWrapper $streamScript $out --add-flags $conf
@@ -1440,6 +1485,8 @@ let
       inherit (stream) imageName;
       passthru = { inherit (stream) imageTag; };
       nativeBuildInputs = compress.nativeInputs;
+      strictDeps = true;
+      __structuredAttrs = true;
     } "${stream} | ${compress.compress} > $out";
 
   /**
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index a3651c72dbcf..4c2765460430 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -926,15 +926,14 @@ rec {
     '';
   };
 
-  nix-shell-pass-as-file = streamNixShellImage {
-    name = "nix-shell-pass-as-file";
+  nix-shell-pass-string = streamNixShellImage {
+    name = "nix-shell-pass-string";
     tag = "latest";
     drv = pkgs.mkShell {
       str = "this is a string";
-      passAsFile = [ "str" ];
     };
     command = ''
-      cat "$strPath"
+      printf "%s" "$str"
     '';
   };
 
diff --git a/pkgs/build-support/docker/make-layers.nix b/pkgs/build-support/docker/make-layers.nix
index 9d8bdcd539f3..43db50311ee7 100644
--- a/pkgs/build-support/docker/make-layers.nix
+++ b/pkgs/build-support/docker/make-layers.nix
@@ -19,6 +19,7 @@ else
   runCommand "docker-layers"
     {
       __structuredAttrs = true;
+      strictDeps = true;
       # graph, exclude_paths and pipeline are expected by the
       # flatten_references_graph executable.
       exportReferencesGraph.graph = closureRoots;
diff --git a/pkgs/build-support/docker/nix-prefetch-docker.nix b/pkgs/build-support/docker/nix-prefetch-docker.nix
index d04eb6b609ac..25d1b97e2ca7 100644
--- a/pkgs/build-support/docker/nix-prefetch-docker.nix
+++ b/pkgs/build-support/docker/nix-prefetch-docker.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  strictDeps = true;
+
   dontUnpack = true;
 
   installPhase = ''
@@ -31,6 +33,8 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Script used to obtain source hashes for dockerTools.pullImage";
     mainProgram = "nix-prefetch-docker";
diff --git a/pkgs/build-support/docker/tarsum.nix b/pkgs/build-support/docker/tarsum.nix
index e4ac7d2a2462..ae057510fdd1 100644
--- a/pkgs/build-support/docker/tarsum.nix
+++ b/pkgs/build-support/docker/tarsum.nix
@@ -11,7 +11,10 @@ stdenv.mkDerivation {
   inherit (docker) version;
 
   nativeBuildInputs = [ go ];
-  disallowedReferences = [ go ];
+  outputChecks.out.disallowedReferences = [ go ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   dontUnpack = true;
 
