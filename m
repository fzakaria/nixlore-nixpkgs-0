From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lidarr: link against nixpkgs sqlite
Date: Fri, 30 Oct 2026 16:12:22 +0000
Message-ID: <581035.patch.3f7df724bc39@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/3f7df724bc39f79ac42e7bf0d1d30ba9458e8128
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index fb76b6f498f3..9915357874c1 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -15,7 +15,9 @@
   writeText,
 }:
 let
+  inherit (stdenvNoCC.hostPlatform.extensions) sharedLibrary;
   fpcalc = lib.getExe chromaprint;
+  libsqlite3 = "${lib.getLib sqlite}/lib/libsqlite3${sharedLibrary}";
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
 buildDotnetModule (finalAttrs: {
@@ -41,19 +43,19 @@ buildDotnetModule (finalAttrs: {
   postInstall = ''
     cp -a -- ${finalAttrs.passthru.frontend} "$dotnetInstallPath"/UI
     cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
+    ln -sf -- ${libsqlite3} "$dotnetInstallPath"/libe_sqlite3${sharedLibrary}
     ln -s -- ${fpcalc} "$dotnetInstallPath"/fpcalc
   '';
 
   nugetDeps = ./deps.json;
 
-  runtimeDeps = [ sqlite ];
-
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
 
   doCheck = true;
 
   preCheck = ''
+    ln -sf -- ${libsqlite3} _tests/net8.0/${rid}/libe_sqlite3${sharedLibrary}
     ln -s -- ${fpcalc} _tests/net8.0/${rid}/fpcalc
   '';
 
