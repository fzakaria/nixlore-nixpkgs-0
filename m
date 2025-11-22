From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dockerTools: parameterize preserveXAttrsInRootLayer
Date: Sat, 22 Nov 2025 12:44:11 +0000
Message-ID: <463986.patch.be6079ca82f3@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986/commits/be6079ca82f308d33d9aedfe72a9cf327625f337
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-tools.nix          |  2 ++
 pkgs/build-support/docker/default.nix | 12 +++++++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 02d5a65dbfc5..17d2c38af295 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -98,6 +98,7 @@ let
       cp /bin/test-script /test-script
       bin/setcap 'cap_net_bind_service=+ep' /test-script
     '';
+    preserveXAttrsInRootLayer = true;
   };
 
   layeredXattrsTestImage = pkgs.dockerTools.streamLayeredImage {
@@ -111,6 +112,7 @@ let
       cp bin/test-script test-script
       bin/setcap 'cap_net_bind_service=+ep' test-script
     '';
+    preserveXAttrsInRootLayer = true;
   };
 in
 {
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 6355e67fe0db..239f82690581 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -506,6 +506,8 @@ rec {
       buildVMMemorySize ? 512,
       # Commands (bash) to run on the layer; these do not require sudo.
       extraCommands ? "",
+      # Whether to include xattrs in the root layer.
+      preserveXAttrsInRootLayer ? false,
     }:
     # Generate an executable script from the `runAsRoot` text.
     let
@@ -563,7 +565,7 @@ rec {
 
         echo "Packing layer..."
         mkdir -p $out
-        tarhash=$(tar --xattrs --xattrs-include='*' -C layer --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf - . |
+        tarhash=$(tar ${lib.optionalString preserveXAttrsInRootLayer ''--xattrs --xattrs-include='*' ''}-C layer --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf - . |
                     tee -p $out/layer.tar |
                     ${lib.getExe tarsum})
 
@@ -650,6 +652,8 @@ rec {
       contents ? null,
       # Meta options to set on the resulting derivation.
       meta ? { },
+      # Whether to include xattrs in the root layer.
+      preserveXAttrsInRootLayer ? false,
     }:
 
     let
@@ -717,6 +721,7 @@ rec {
               runAsRoot
               diskSize
               buildVMMemorySize
+              preserveXAttrsInRootLayer
               ;
             extraCommands = extraCommandsWithDB;
             copyToRoot = rootContents;
@@ -1029,6 +1034,7 @@ rec {
       layeringPipeline ? null,
       # Enables debug logging for the layering pipeline.
       debug ? false,
+      preserveXAttrsInRootLayer ? false,
     }:
     assert (
       lib.assertMsg (layeringPipeline == null -> maxLayers > 1)
@@ -1092,7 +1098,7 @@ rec {
                   source $stdenv/setup
                   eval "$fakeRootCommands"
                   tar \
-                    --xattrs --xattrs-include='"'"'*'"'"' \
+                    ${lib.optionalString preserveXAttrsInRootLayer ''--xattrs --xattrs-include='"'"'*'"'"' ''}\
                     --sort name \
                     --exclude=./dev \
                     --exclude=./proc \
@@ -1112,7 +1118,7 @@ rec {
                   cd old_out
                   eval "$fakeRootCommands"
                   tar \
-                    --xattrs --xattrs-include='"'"'*'"'"' \
+                    ${lib.optionalString preserveXAttrsInRootLayer ''--xattrs --xattrs-include='"'"'*'"'"' ''}\
                     --sort name \
                     --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
                     --hard-dereference \
