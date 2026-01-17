From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.git: 2.95.0-pre-20260103_d387c9113c73 -> 2.95.0-pre-20260131_64d610fddca5
Date: Sat, 17 Jan 2026 11:22:08 +0000
Message-ID: <480992.patch.340121902cc4@nixpkgs.nixlore.dev>
In-Reply-To: <480992@nixpkgs.nixlore.dev>
References: <480992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480992/commits/340121902cc4ce0208dbe8ca2ddb131082810ca7
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/lix/common-lix.nix     | 41 +++++++++++++++----
 pkgs/tools/package-management/lix/default.nix |  8 ++--
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 7e0ddc4f4846..a92f6616b1da 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -33,6 +33,7 @@ assert lib.assertMsg (
   cargo,
   curl,
   cmake,
+  darwin,
   doxygen,
   editline,
   flex,
@@ -61,6 +62,7 @@ assert lib.assertMsg (
   buildPackages,
   pkg-config,
   rapidcheck,
+  rust-cbindgen,
   sqlite,
   systemtap-sdt,
   util-linuxMinimal,
@@ -152,6 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
         p.aiohttp
         p.pytest
         p.pytest-xdist
+        p.pyxattr
       ]
       ++ lib.optionals usesCapnp [ p.pycapnp ]
     ))
@@ -187,7 +190,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals parseToYAML [ yq ]
   ++ lib.optionals usesCapnp [ capnproto ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ]
-  ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ];
+  ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ]
+  ++ lib.optionals (lib.versionAtLeast version "2.95") [ rust-cbindgen ]
+  ++ lib.optionals (lib.versionAtLeast version "2.95" && finalAttrs.doInstallCheck) [ curl ];
 
   buildInputs = [
     boost
@@ -303,13 +308,33 @@ stdenv.mkDerivation (finalAttrs: {
       [
         (lib.mesonOption "build-test-shell" "${pkgsStatic.busybox}/bin")
       ]
-  ++
-    lib.optionals
-      (stdenv.hostPlatform.isLinux && finalAttrs.doInstallCheck && lib.versionAtLeast version "2.95")
-      [
-        (lib.mesonOption "build-test-env" "${pkgsStatic.busybox}/bin")
-        (lib.mesonOption "build-test-shell" "${pkgsStatic.bash}/bin")
-      ];
+  ++ (
+    lib.optionals (finalAttrs.doInstallCheck && lib.versionAtLeast version "2.95") (
+      if stdenv.hostPlatform.isLinux then
+        [
+          (lib.mesonOption "build-test-env" (
+            lib.makeBinPath [
+              pkgsStatic.busybox
+              pkgsStatic.acl
+            ]
+          ))
+          (lib.mesonOption "build-test-shell" "${pkgsStatic.bash}/bin")
+        ]
+      else
+        [
+          (lib.mesonOption "build-test-env" (
+            lib.makeBinPath [
+              darwin.file_cmds
+              darwin.shell_cmds
+              darwin.text_cmds
+            ]
+          ))
+        ]
+    )
+    ++ lib.optionals (lib.versionAtLeast version "2.95") [
+      (lib.mesonBool "enable-contrib-plugins" (!stdenv.hostPlatform.isStatic))
+    ]
+  );
 
   ninjaFlags = [ "-v" ];
 
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 747b76175641..97c50a1e99c4 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -251,20 +251,20 @@ lib.makeExtensible (
       attrName = "git";
 
       lix-args = rec {
-        version = "2.95.0-pre-20260103_${builtins.substring 0 12 src.rev}";
+        version = "2.95.0-pre-20260131_${builtins.substring 0 12 src.rev}";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
-          rev = "d387c9113c73f04bed46dbdd59b6c36de2253d73";
-          hash = "sha256-jYUcmXA4FNwoJtxRgH+Be96wQv8h9Y9dByYf+KmcgK4=";
+          rev = "64d610fddca5235920369818dcd3e8a3fa4579d7";
+          hash = "sha256-OVFxBQoQDeX0Jgu54qKHcdR4NkrUVze1bvZfthzB898=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
           name = "lix-${version}";
           inherit src;
-          hash = "sha256-APm8m6SVEAO17BBCka13u85/87Bj+LePP7Y3zHA3Mpg=";
+          hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
         };
       };
     };
