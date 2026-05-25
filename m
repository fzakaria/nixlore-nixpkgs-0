From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] renode: bump dotnet 9 -> 10
Date: Mon, 25 May 2026 13:55:07 +0000
Message-ID: <524027.patch.42374a69734a@nixpkgs.nixlore.dev>
In-Reply-To: <524027@nixpkgs.nixlore.dev>
References: <524027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524027/commits/42374a69734a6571c018f45a774247c6ef86ac84
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Samuel Silva <samuel@ossystems.com.br>
---
 pkgs/by-name/re/renode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
index 746ec655cfbc..9e2b83b7c8d0 100644
--- a/pkgs/by-name/re/renode/package.nix
+++ b/pkgs/by-name/re/renode/package.nix
@@ -70,13 +70,13 @@ buildDotnetModule rec {
 
   projectFile = "Renode_NET.sln";
 
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   nugetDeps = ./deps.json;
 
   patches = [ ./renode-test.patch ];
 
-  dotnetFlags = [ "-p:TargetFrameworks=net9.0" ];
+  dotnetFlags = [ "-p:TargetFrameworks=net10.0" ];
 
   prePatch = ''
     sed -i 's/AssemblyVersion("%VERSION%.*")/AssemblyVersion("${version}.0")/g' src/Renode/Properties/AssemblyInfo.template
@@ -159,7 +159,7 @@ buildDotnetModule rec {
     ln -s $out/lib/*.so src/Infrastructure/src/Emulator/Cores/bin/Release/lib
   '';
 
-  dotnetInstallFlags = [ "-p:TargetFramework=net9.0" ];
+  dotnetInstallFlags = [ "-p:TargetFramework=net10.0" ];
 
   postInstall = ''
     mkdir -p $out/lib/renode
