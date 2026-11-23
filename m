From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] sonarr: drop redundant dotnetTestFlags
Date: Mon, 23 Nov 2026 08:54:18 +0000
Message-ID: <592026.patch.289f93eddc1a@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/289f93eddc1a2326d143f1f2a2256c5623f5f332
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 3d8c609e13c6..4b49584ac1fa 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -149,11 +149,6 @@ buildDotnetModule {
     "src/NzbDrone.Test.Common/Sonarr.Test.Common.csproj"
   ];
 
-  # https://github.com/NixOS/nixpkgs/pull/491217
-  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
-    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
-  ];
-
   dotnetFlags = [
     "--property:TargetFramework=net10.0"
     "--property:EnableAnalyzers=false"
