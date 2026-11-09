From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] knossosnet: enable parallel building
Date: Mon, 09 Nov 2026 21:34:21 +0000
Message-ID: <585709.patch.29cd8a105d98@nixpkgs.nixlore.dev>
In-Reply-To: <585709@nixpkgs.nixlore.dev>
References: <585709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585709/commits/29cd8a105d986ea5624c2b28d670e5bf39350be9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 105abcdffde4..c068d93480d1 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -53,8 +53,6 @@ buildDotnetModule (finalAttrs: {
   ];
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  # IO errors in build due to solution building race
-  enableParallelBuilding = false;
   executables = [ "Knossos.NET" ];
   nugetDeps = ./deps.json;
   projectFile = "Knossos.NET/Knossos.NET.csproj";
@@ -70,7 +68,7 @@ buildDotnetModule (finalAttrs: {
     license = lib.licenses.gpl3Only;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
-      binaryNativeCode
+      binaryNativeCode # prebuilt innoextract and 7-Zip in Assets/utils
     ];
     maintainers = with lib.maintainers; [ cdombroski ];
     platforms = lib.platforms.unix;
