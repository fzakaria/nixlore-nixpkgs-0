From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Fri, 23 Oct 2026 14:52:41 +0000
Message-ID: <574338.c6367733850@nixpkgs.nixlore.dev>
In-Reply-To: <574338@nixpkgs.nixlore.dev>
References: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338#issuecomment-6367733850
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asmundo this should work around the 10.0.4xx failure:
```patch
From 3a2fa15791e6682065c5bf4c6496d1c68b80a477 Mon Sep 17 00:00:00 2001
From: David McFarland <corngood@gmail.com>
Date: Fri, 23 Oct 2026 11:51:45 -0300
Subject: [PATCH] fixup! dotnetCorePackages.sdk_10_0: 10.0.401 -> 10.0.402

---
 pkgs/development/compilers/dotnet/source/vmr.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 541f7a406881..d991ca80b2e8 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -389,6 +389,12 @@ stdenv.mkDerivation {
     # copy the patched script into runtime
     # v10+ does this itself in UpdateEngCommonFiles
     cp src/{arcade,runtime}/eng/common/native/init-compiler.sh
+  ''
+  + lib.optionalString (lib.versionAtLeast version "10.0.402" && lib.versionOlder version "11") ''
+    # https://github.com/dotnet/dotnet/issues/10416
+    substituteInPlace \
+      src/arcade/src/Microsoft.DotNet.ArcadeAzureIntegration/Microsoft.DotNet.ArcadeAzureIntegration.csproj \
+        --replace-fail ';$(NetMinimum)' ""
   '';
 
   prepFlags = [
-- 
2.55.0

```
