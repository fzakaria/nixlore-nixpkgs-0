From: "Danil Suetin" <suetin085@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose: add plugin support
Date: Sat, 11 Oct 2025 00:16:05 +0000
Message-ID: <450849.patch.625ceffaa516@nixpkgs.nixlore.dev>
In-Reply-To: <450849@nixpkgs.nixlore.dev>
References: <450849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450849/commits/625ceffaa51679360e443cb828cd6b75ed99afcf
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker/compose.nix             | 14 +++++++++++++-
 .../virtualization/docker/default.nix             | 15 ++++++++++++---
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index c02b5817bb1f..cdd7708ec841 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -2,8 +2,15 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  symlinkJoin,
+  extraPlugins ? [ ],
 }:
-
+let
+  pluginsRef = symlinkJoin {
+    name = "docker-plugins";
+    paths = extraPlugins;
+  };
+in
 buildGoModule rec {
   pname = "docker-compose";
   version = "2.39.4";
@@ -20,6 +27,11 @@ buildGoModule rec {
     rm -rf pkg/e2e/
   '';
 
+  preBuild = lib.optionalString (extraPlugins != [ ]) ''
+    substituteInPlace vendor/github.com/docker/cli/cli-plugins/manager/manager_unix.go \
+      --replace-fail /usr/libexec/docker/cli-plugins "${pluginsRef}/libexec/docker/cli-plugins"
+  '';
+
   vendorHash = "sha256-Uqzul9BiXHAJ1BxlOtRS68Tg71SDva6kg3tv7c6ar2E=";
 
   ldflags = [
diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 26754231051b..2ca40fee36d7 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -18,6 +18,7 @@ let
       composeSupport ? true,
       sbomSupport ? false,
       initSupport ? false,
+      extraPlugins ? [ ],
       # package dependencies
       stdenv,
       fetchFromGitHub,
@@ -246,11 +247,19 @@ let
         }
       );
 
-      plugins =
+      # compose is added later to avoid infinite recursion, since this list is
+      # also passed to compose derivation
+      pluginsWithoutCompose =
         lib.optionals buildxSupport [ docker-buildx ]
-        ++ lib.optionals composeSupport [ docker-compose ]
         ++ lib.optionals sbomSupport [ docker-sbom ]
-        ++ lib.optionals initSupport [ docker-init ];
+        ++ lib.optionals initSupport [ docker-init ]
+        ++ extraPlugins;
+
+      plugins =
+        pluginsWithoutCompose
+        ++ lib.optionals composeSupport [
+          (docker-compose.override { extraPlugins = pluginsWithoutCompose; })
+        ];
 
       pluginsRef = symlinkJoin {
         name = "docker-plugins";
