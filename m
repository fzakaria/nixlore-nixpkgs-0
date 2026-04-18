From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] dotnetCorePackages.sdk_10_0-source: use 2xx sdk
Date: Sat, 18 Apr 2026 16:21:49 +0000
Message-ID: <511181.patch.887f54875e63@nixpkgs.nixlore.dev>
In-Reply-To: <511181@nixpkgs.nixlore.dev>
References: <511181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511181/commits/887f54875e63abe05378ab910b7623796db9469e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A source-built 2xx sdk was added, but this alias wasn't using it.

(cherry picked from commit 3a881b7301f668e4d2970261271cf79e23208207)
---
 pkgs/development/compilers/dotnet/10.0.2xx/default.nix | 2 +-
 pkgs/development/compilers/dotnet/default.nix          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/10.0.2xx/default.nix b/pkgs/development/compilers/dotnet/10.0.2xx/default.nix
index 1cb184e6f305..a47eb409fccb 100644
--- a/pkgs/development/compilers/dotnet/10.0.2xx/default.nix
+++ b/pkgs/development/compilers/dotnet/10.0.2xx/default.nix
@@ -5,7 +5,7 @@
 callPackage ../dotnet.nix {
   releaseManifestFile = ./release.json;
   releaseInfoFile = ./release-info.json;
-  bootstrapSdk = dotnetCorePackages.sdk_10_0_1xx;
+  bootstrapSdk = dotnetCorePackages.dotnet_10.sdk;
   depsFile = ./deps.json;
   fallbackTargetPackages = dotnetCorePackages.sdk_10_0_2xx-bin.targetPackages;
 }
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index b700c3bb1ad8..ab80554a81ca 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -187,7 +187,7 @@ pkgs
   sdk_8_0-source = if !pkgs.dotnet_8.vmr.meta.broken then pkgs.dotnet_8.sdk else pkgs.sdk_8_0_1xx-bin;
   sdk_9_0-source = if !pkgs.dotnet_9.vmr.meta.broken then pkgs.dotnet_9.sdk else pkgs.sdk_9_0_1xx-bin;
   sdk_10_0-source =
-    if !pkgs.dotnet_10.vmr.meta.broken then pkgs.dotnet_10.sdk else pkgs.sdk_10_0_1xx-bin;
+    if !pkgs.dotnet_10.vmr.meta.broken then pkgs.dotnet_10_0_2xx.sdk else pkgs.sdk_10_0_2xx-bin;
   sdk_11_0-source =
     if !pkgs.dotnet_11.vmr.meta.broken then pkgs.dotnet_11.sdk else pkgs.sdk_11_0_1xx-bin;
   runtime_8_0 = sdk_8_0.runtime;
