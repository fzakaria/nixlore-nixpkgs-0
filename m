From: "Robin Heggelund Hansen" <git@heghan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inklecate: Remove aarch64 as bad platform after testing on relevant platforms
Date: Thu, 06 Aug 2026 06:23:59 +0000
Message-ID: <549762.patch.a7c2ee698164@nixpkgs.nixlore.dev>
In-Reply-To: <549762@nixpkgs.nixlore.dev>
References: <549762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549762/commits/a7c2ee69816490b11a2325eed7eff611747c268e
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inklecate/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/inklecate/package.nix b/pkgs/by-name/in/inklecate/package.nix
index 4ff83e0b78a9..0cee32055a36 100644
--- a/pkgs/by-name/in/inklecate/package.nix
+++ b/pkgs/by-name/in/inklecate/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
@@ -23,8 +22,6 @@ buildDotnetModule rec {
     find . -name "*.csproj" -exec sed -i 's/netstandard1.0;//g' {} +
   '';
 
-  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
-
   projectFile = "inklecate/inklecate.csproj";
   nugetDeps = ./deps.json;
   executables = [ "inklecate" ];
@@ -42,7 +39,8 @@ buildDotnetModule rec {
     downloadPage = "https://github.com/inkle/ink/";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    badPlatforms = lib.platforms.aarch64;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      robinheghan
+    ];
   };
 }
