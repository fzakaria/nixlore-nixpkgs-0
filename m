From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.dotnet_9.vmr: fix aarch64-linux build issue
Date: Thu, 05 Nov 2026 20:06:37 +0000
Message-ID: <583766.patch.6eb44f37e3ab@nixpkgs.nixlore.dev>
In-Reply-To: <583766@nixpkgs.nixlore.dev>
References: <583766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583766/commits/6eb44f37e3abf28aabd2f35cf38faf1a4b9b5076
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/source/vmr.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 29454a0136e3..5a279034ccf4 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -165,6 +165,14 @@ stdenv.mkDerivation {
     ++ lib.optionals (lib.versionAtLeast version "9" && lib.versionOlder version "10") [
       ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
       ./vmr-compiler-opt-v9.patch
+
+      # fixes 'error : Object reference not set to an instance of an object.' when building MSBuildLocator.proj
+      (fetchpatch2 {
+        url = "https://github.com/NuGet/NuGet.Client/pull/7744.patch";
+        stripLen = 1;
+        extraPrefix = "src/nuget-client/";
+        hash = "sha256-Sz+IqjiuwW2aYpukWavRWPX7Ejrgf5bWtkOA65YlOo8=";
+      })
     ]
     ++ lib.optionals (lib.versionOlder version "9") [
       ./fix-aspnetcore-portable-build.patch
