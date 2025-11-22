From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dockerTools: preserve xattrs from buildImage root-layer and layeredImage fakeroot-layer
Date: Sat, 22 Nov 2025 12:44:10 +0000
Message-ID: <463986.patch.c4844928fffc@nixpkgs.nixlore.dev>
In-Reply-To: <463986@nixpkgs.nixlore.dev>
References: <463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463986/commits/c4844928fffcb68d0560a0db0d55fd48ca1ee227
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-tools.nix          | 38 +++++++++++++++++++++++++++
 pkgs/build-support/docker/default.nix |  4 ++-
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 637d4f218460..02d5a65dbfc5 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -86,6 +86,32 @@ let
       ];
     };
   };
+
+  buildImageXattrsTestImage = pkgs.dockerTools.buildImage {
+    name = "xattrs-test";
+    tag = "latest";
+    copyToRoot = [
+      pkgs.libcap
+      (pkgs.writeShellScriptBin "test-script" "echo test")
+    ];
+    runAsRoot = ''
+      cp /bin/test-script /test-script
+      bin/setcap 'cap_net_bind_service=+ep' /test-script
+    '';
+  };
+
+  layeredXattrsTestImage = pkgs.dockerTools.streamLayeredImage {
+    name = "xattrs-layered-test";
+    tag = "latest";
+    contents = [
+      pkgs.libcap
+      (pkgs.writeShellScriptBin "test-script" "echo test")
+    ];
+    fakeRootCommands = ''
+      cp bin/test-script test-script
+      bin/setcap 'cap_net_bind_service=+ep' test-script
+    '';
+  };
 in
 {
   name = "docker-tools";
@@ -598,5 +624,17 @@ in
             "${nonRootTestImage} | docker load",
             "docker run --rm ${chownTestImage.imageName} | diff /dev/stdin <(echo 12345:12345)"
         )
+
+    with subtest("buildImage: preserve root xattrs"):
+        docker.succeed(
+            "docker load <${buildImageXattrsTestImage}",
+            "docker run --rm ${buildImageXattrsTestImage.imageName} getcap /test-script | diff /dev/stdin <(echo '/test-script cap_net_bind_service=ep')"
+        )
+
+    with subtest("streamLayeredImage: preserve fakeroot xattrs"):
+        docker.succeed(
+            "${layeredXattrsTestImage} | docker load",
+            "docker run --rm ${layeredXattrsTestImage.imageName} getcap /test-script | diff /dev/stdin <(echo '/test-script cap_net_bind_service=ep')"
+        )
   '';
 }
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ccc6709160ba..6355e67fe0db 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -563,7 +563,7 @@ rec {
 
         echo "Packing layer..."
         mkdir -p $out
-        tarhash=$(tar -C layer --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf - . |
+        tarhash=$(tar --xattrs --xattrs-include='*' -C layer --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf - . |
                     tee -p $out/layer.tar |
                     ${lib.getExe tarsum})
 
@@ -1092,6 +1092,7 @@ rec {
                   source $stdenv/setup
                   eval "$fakeRootCommands"
                   tar \
+                    --xattrs --xattrs-include='"'"'*'"'"' \
                     --sort name \
                     --exclude=./dev \
                     --exclude=./proc \
@@ -1111,6 +1112,7 @@ rec {
                   cd old_out
                   eval "$fakeRootCommands"
                   tar \
+                    --xattrs --xattrs-include='"'"'*'"'"' \
                     --sort name \
                     --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
                     --hard-dereference \
