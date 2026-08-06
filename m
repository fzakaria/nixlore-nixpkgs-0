From: "paczek" <96132992+paczek654321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grayjay: 17 -> 18
Date: Thu, 06 Aug 2026 03:29:59 +0000
Message-ID: <549739.patch.afaf30aa652f@nixpkgs.nixlore.dev>
In-Reply-To: <549739@nixpkgs.nixlore.dev>
References: <549739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549739/commits/afaf30aa652f23a5766e965cd38afe59172e04ae
X-GitHub-Login: paczek654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 1de247f231af..e6a52f4f0489 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -1,6 +1,7 @@
 {
   buildDotnetModule,
   fetchFromGitLab,
+  fetchurl,
   dotnetCorePackages,
   buildNpmPackage,
   lib,
@@ -39,15 +40,16 @@
   krb5,
   wrapGAppsHook3,
   _experimental-update-script-combinators,
+  unzip
 }:
 let
-  version = "17";
+  version = "18";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-/oeoLXKewjYkCO7naZNOzauWm1OYDKnsxXY9EkI7fTM=";
+    hash = "sha256-dhXUjj9x8v1bfHLPxNtcysj/eKeT3kkSeVuX6PKoykE=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
@@ -66,6 +68,10 @@ let
       runHook postInstall
     '';
   };
+  justcefNative = fetchurl {
+	url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
+	hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
+  };
 in
 buildDotnetModule (finalAttrs: {
   pname = "grayjay";
@@ -90,6 +96,7 @@ buildDotnetModule (finalAttrs: {
     autoPatchelfHook
     wrapGAppsHook3
     copyDesktopItems
+	unzip
   ];
 
   dontWrapGApps = true;
@@ -110,7 +117,7 @@ buildDotnetModule (finalAttrs: {
     "Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj"
     "Grayjay.Desktop.CEF/Grayjay.Desktop.CEF.csproj"
     "FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj"
-    "JustCef/DotCef.csproj"
+    "JustCef/JustCef.csproj"
   ];
 
   testProjectFile = [
@@ -136,10 +143,14 @@ buildDotnetModule (finalAttrs: {
   preBuild = ''
     rm -r Grayjay.ClientServer/wwwroot/web
     cp -r ${frontend} Grayjay.ClientServer/wwwroot/web
+	
+	mkdir -p JustCef/obj/justcef/net8.0/1/linux-x64
+  	cp ${justcefNative} \
+	JustCef/obj/justcef/net8.0/1/linux-x64/JustCefNative-linux-x64.zip
   '';
 
   postInstall = ''
-    chmod +x $out/lib/grayjay/cef/dotcefnative
+    chmod +x $out/lib/grayjay/cef/justcefnative
     chmod +x $out/lib/grayjay/ffmpeg
     rm $out/lib/grayjay/Portable
     ln -s /tmp/grayjay-launch $out/lib/grayjay/launch
