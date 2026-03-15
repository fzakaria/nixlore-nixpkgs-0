From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galaxy-buds-client: pin dotnet sdk to 10_0_1xx
Date: Sun, 15 Mar 2026 21:54:46 +0000
Message-ID: <500221.patch.0487ddcda97b@nixpkgs.nixlore.dev>
In-Reply-To: <500221@nixpkgs.nixlore.dev>
References: <500221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500221/commits/0487ddcda97be681620df772faf53cadf89e9ff5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build error when 10_0_2xx is introduced.
---
 pkgs/by-name/ga/galaxy-buds-client/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/galaxy-buds-client/package.nix b/pkgs/by-name/ga/galaxy-buds-client/package.nix
index ab447dabb11e..b95111ba1fa9 100644
--- a/pkgs/by-name/ga/galaxy-buds-client/package.nix
+++ b/pkgs/by-name/ga/galaxy-buds-client/package.nix
@@ -30,7 +30,7 @@ buildDotnetModule rec {
 
   projectFile = [ "GalaxyBudsClient/GalaxyBudsClient.csproj" ];
   nugetDeps = ./deps.json;
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
   dotnetFlags =
     lib.optionals stdenv.hostPlatform.isx86_64 [ "-p:Runtimeidentifier=linux-x64" ]
