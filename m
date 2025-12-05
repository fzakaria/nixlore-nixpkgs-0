From: "Harry Peach" <harrypeach1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] docker: update from 28.5.1 to 29.1.1
Date: Fri, 05 Dec 2025 19:03:55 +0000
Message-ID: <468198.patch.37bc2bc1cea5@nixpkgs.nixlore.dev>
In-Reply-To: <468198@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198/commits/37bc2bc1cea5bd11b56565ccd8f7b840ecfc09ec
X-GitHub-Login: HarryPeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker/default.nix         | 73 +++++++++++++++----
 1 file changed, 58 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 8f46a0930a58..7d28ae8a7646 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -18,6 +18,8 @@ let
       composeSupport ? true,
       sbomSupport ? false,
       initSupport ? false,
+      # Enables build changes specific to v29+ (nftables, runc shim v2)
+      mobyV29 ? false,
       # package dependencies
       stdenv,
       fetchFromGitHub,
@@ -39,6 +41,7 @@ let
       docker-sbom,
       docker-init,
       iptables,
+      nftables,
       e2fsprogs,
       xz,
       util-linuxMinimal,
@@ -167,19 +170,23 @@ let
           ++ lib.optionals withLvm [ lvm2 ]
           ++ lib.optionals withBtrfs [ btrfs-progs ]
           ++ lib.optionals withSystemd [ systemd ]
-          ++ lib.optionals withSeccomp [ libseccomp ];
+          ++ lib.optionals withSeccomp [ libseccomp ]
+          ++ lib.optionals mobyV29 [ nftables ];
 
           extraPath = lib.optionals stdenv.hostPlatform.isLinux (
-            lib.makeBinPath [
-              iproute2
-              iptables
-              e2fsprogs
-              xz
-              xfsprogs
-              procps
-              util-linuxMinimal
-              gitMinimal
-            ]
+            lib.makeBinPath (
+              [
+                iproute2
+                iptables
+                e2fsprogs
+                xz
+                xfsprogs
+                procps
+                util-linuxMinimal
+                gitMinimal
+              ]
+              ++ lib.optionals mobyV29 [ nftables ]
+            )
           );
 
           extraUserPath = lib.optionals (stdenv.hostPlatform.isLinux && !clientOnly) (
@@ -190,9 +197,15 @@ let
             ]
           );
 
-          postPatch = ''
-            patchShebangs hack/make.sh hack/make/ hack/with-go-mod.sh
-          '';
+          postPatch =
+            if mobyV29 then
+              ''
+                patchShebangs hack/make.sh hack/make/
+              ''
+            else
+              ''
+                patchShebangs hack/make.sh hack/make/ hack/with-go-mod.sh
+              '';
 
           buildPhase = ''
             runHook preBuild
@@ -217,7 +230,18 @@ let
               --prefix PATH : "$out/libexec/docker:$extraPath"
 
             ln -s ${docker-containerd}/bin/containerd $out/libexec/docker/containerd
-            ln -s ${docker-containerd}/bin/containerd-shim $out/libexec/docker/containerd-shim
+          ''
+          + (
+            if mobyV29 then
+              ''
+                ln -s ${docker-containerd}/bin/containerd-shim-runc-v2 $out/libexec/docker/containerd-shim-runc-v2
+              ''
+            else
+              ''
+                ln -s ${docker-containerd}/bin/containerd-shim $out/libexec/docker/containerd-shim
+              ''
+          )
+          + ''
             ln -s ${docker-runc}/bin/runc $out/libexec/docker/runc
             ln -s ${docker-tini}/bin/tini-static $out/libexec/docker/docker-init
 
@@ -425,4 +449,23 @@ in
       tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
     };
 
+  docker_29 =
+    let
+      version = "29.1.2";
+    in
+    callPackage dockerGen {
+      inherit version;
+      cliRev = "v${version}";
+      cliHash = "sha256-dmoCHxXOYalJCaqq32MdsAEJ+xq0aH/8fOpJHVnBxxU=";
+      mobyRev = "docker-v${version}";
+      mobyHash = "sha256-SRMaPAdg2nlWuKKQILZEGHZO6TGLh2Ci1UIWqcyo6IM=";
+      runcRev = "v1.3.4";
+      runcHash = "sha256-1IfY08sBoDpbLrwz1AKBRSTuCZyOgQzYPHTDUI6fOZ8=";
+      containerdRev = "v2.2.0";
+      containerdHash = "sha256-LXBGA03FTrrbxlH+DxPBFtp3/AYQf096YE2rpe6A+WM=";
+      tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
+      tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
+      mobyV29 = true;
+    };
+
 }
