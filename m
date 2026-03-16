From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Mon, 16 Mar 2026 20:48:39 +0000
Message-ID: <500511.patch.fe1475054aac@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511/commits/fe1475054aac539eeb12a1891ab5f250ec51c11f
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/fetch-nupkg/overrides.nix          | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 89f8308802cc..4e3fbc37e093 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -6,6 +6,13 @@
   libice,
   libsm,
   libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxrandr,
+  gtk3,
+  libGL,
+  vulkan-loader,
   stdenv,
   writeText,
 }:
@@ -54,12 +61,25 @@
     package.overrideAttrs (
       old:
       lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-        setupHook = writeText "setupHook.sh" ''
-          prependToVar dotnetRuntimeDeps \
-            "${lib.getLib libice}" \
-            "${lib.getLib libsm}" \
-            "${lib.getLib libx11}"
-        '';
+        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ dotnetCorePackages.autoPatchcilHook ];
+
+        buildInputs = old.buildInputs or [ ] ++ [
+          libice
+          libsm
+          libx11
+          libxcursor
+          libxext
+          libxi
+          libxrandr
+          gtk3
+          libGL
+          vulkan-loader
+        ];
+
+        autoPatchcilRuntimeId = dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system;
+        autoPatchcilIgnoreMissingDeps = [
+          "libc"
+        ];
       }
     );
 
