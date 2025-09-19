From: "Edgar Lee" <122112154+elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix IFD in nix-snapshotter passthru by stop depending on package.nix from source repo
Date: Fri, 19 Sep 2025 12:59:13 +0000
Message-ID: <444336.patch.6546235ce7d4@nixpkgs.nixlore.dev>
In-Reply-To: <444336@nixpkgs.nixlore.dev>
References: <444336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444336/commits/6546235ce7d4cfaa08cd699f46aa7019305f629e
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-snapshotter/package.nix | 168 +++++++++++++++++---
 1 file changed, 148 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ni/nix-snapshotter/package.nix b/pkgs/by-name/ni/nix-snapshotter/package.nix
index a77ec1f168c4..e4b0196bcac1 100644
--- a/pkgs/by-name/ni/nix-snapshotter/package.nix
+++ b/pkgs/by-name/ni/nix-snapshotter/package.nix
@@ -1,34 +1,162 @@
 {
-  lib,
   buildGoModule,
   callPackage,
+  closureInfo,
   fetchFromGitHub,
+  lib,
+  runCommand,
+  writeShellScriptBin,
+  writeText,
 }:
 
 let
-  version = "0.3.0";
+  nix-snapshotter = buildGoModule rec {
+    pname = "nix-snapshotter";
+    version = "0.3.0";
+
+    src = fetchFromGitHub {
+      owner = "pdtpartners";
+      repo = "nix-snapshotter";
+      rev = "v${version}";
+      hash = "sha256-sE5/KCQfgMW1Mkgx8FaecY1f6dcjRfE3z4yYsQjhrRc=";
+    };
 
-  src = fetchFromGitHub {
-    owner = "pdtpartners";
-    repo = "nix-snapshotter";
-    rev = "v${version}";
-    hash = "sha256-sE5/KCQfgMW1Mkgx8FaecY1f6dcjRfE3z4yYsQjhrRc=";
+    vendorHash = "sha256-mWMkDALQ3QvDxgw1Nf0bgWYqeOFDUYKg3UNurNJdD9I=";
+
+    meta = {
+      description = "Brings native understanding of Nix packages to containerd";
+      homepage = "https://github.com/pdtpartners/nix-snapshotter";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [ elpdt852 ];
+    };
   };
 
-  nix-snapshotter-lib = callPackage "${src}/package.nix" { };
+  nix-snapshotter-lib = rec {
+    # buildImage is analogous to the `docker build` command, in that it can be
+    # used to build an OCI image archive that can be loaded into containerd. Note
+    # Note that nix-snapshotter is a containerd plugin, so nix-snapshotter images
+    # will only work with containerd.
+    buildImage =
+      args@{
+        # The image name when exported. When resolvedByNix is enabled, this is
+        # treated as just the package name to help identify the nix store path.
+        name,
+        # The image tag when exported. By default, this mutable "latest" tag.
+        tag ? "latest",
+        # If enabled, the OCI archive will be generated with a special image
+        # reference in the format of "nix:0/nix/store/*.tar", which is resolvable
+        # by nix-snapshotter if configured as the CRI image-service without a
+        # Docker Registry.
+        resolvedByNix ? false,
+        # An image that is used as base image of this image. Any image can be used
+        # as a fromImage, including non-nix images and images built with
+        # pkgs.dockerTools.buildImage.
+        fromImage ? null,
+        # A derivation (or list of derivation) to include in the layer
+        # root. The store path prefix /nix/store/hash-path is removed. The
+        # store path content is then located at the image /.
+        copyToRoot ? null,
+        # An attribute set describing an image configuration as defined in:
+        # https://github.com/opencontainers/image-spec/blob/8b9d41f48198a7d6d0a5c1a12dc2d1f7f47fc97f/specs-go/v1/config.go#L23
+        config ? { },
+      }:
+      let
+        baseName = baseNameOf name;
+
+        configFile = writeText "config-${baseName}.json" (builtins.toJSON config);
+
+        copyToRootList = lib.toList (args.copyToRoot or [ ]);
+
+        runtimeClosureInfo = closureInfo {
+          rootPaths = [ configFile ] ++ copyToRootList;
+        };
+
+        copyToRootFile = writeText "copy-to-root-${baseName}.json" (builtins.toJSON copyToRootList);
+
+        fromImageFlag = lib.optionalString (fromImage != null) ''--from-image "${fromImage}"'';
+
+        image =
+          let
+            imageName = lib.toLower name;
+
+            imageRef = if resolvedByNix then "nix:0${image.outPath}" else "${imageName}:${tag}";
+
+            refFlag = lib.optionalString (!resolvedByNix) ''--ref "${imageRef}"'';
+
+          in
+          runCommand "nix-image-${baseName}.tar"
+            {
+              passthru = {
+                inherit name tag;
+                # For kubernetes pod spec.
+                image = imageRef;
+                copyToRegistry = copyToRegistry image;
+                copyToContainerd = copyToContainerd image;
+              };
+            }
+            ''
+              ${nix-snapshotter}/bin/nix2container build \
+                --config "${configFile}" \
+                --closure "${runtimeClosureInfo}/store-paths" \
+                --copy-to-root "${copyToRootFile}" \
+                ${refFlag} \
+                ${fromImageFlag} \
+                $out
+            '';
+
+      in
+      image;
+
+    # Copies an OCI archive to an OCI registry.
+    copyToRegistry =
+      image:
+      {
+        imageName ? image.name,
+        imageTag ? image.tag,
+        plainHTTP ? false,
+      }:
+      let
+        plainHTTPFlag = if plainHTTP then "--plain-http" else "";
+
+      in
+      writeShellScriptBin "copy-to-registry" ''
+        ${nix-snapshotter}/bin/nix2container push \
+          --ref "${imageName}:${imageTag}" \
+          ${plainHTTPFlag} \
+          ${image}
+      '';
+
+    # Copies an OCI archive into containerd's image store.
+    copyToContainerd =
+      image:
+      args@{
+        address ? null,
+        namespace ? null,
+      }:
+      let
+        addressFlag = if args ? address then "--address ${address}" else "";
+
+        namespaceFlag = if args ? namespace then "--namespace ${namespace}" else "";
+
+      in
+      writeShellScriptBin "copy-to-containerd" ''
+        ${nix-snapshotter}/bin/nix2container \
+          ${addressFlag} \
+          ${namespaceFlag} \
+          load ${image}
+      '';
+
+  };
 
 in
-buildGoModule {
-  pname = "nix-snapshotter";
-  inherit version src;
-  vendorHash = "sha256-mWMkDALQ3QvDxgw1Nf0bgWYqeOFDUYKg3UNurNJdD9I=";
-  passthru = { inherit (nix-snapshotter-lib) buildImage; };
-
-  meta = {
-    description = "Brings native understanding of Nix packages to containerd";
-    homepage = "https://github.com/pdtpartners/nix-snapshotter";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ elpdt852 ];
+nix-snapshotter
+// {
+  passthru = {
+    inherit (nix-snapshotter-lib)
+      buildImage
+      copyToRegistry
+      copyToContainerd
+      ;
   };
 }
