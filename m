From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lidarr: drop redundant dotnetTestFlags
Date: Mon, 23 Nov 2026 08:54:17 +0000
Message-ID: <592026.patch.644d365fb45a@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/644d365fb45aa41e7629a6476dc2ac60728c6433
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 31c09e739fe3..3c8aedb4aa6c 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -80,11 +80,6 @@ buildDotnetModule (finalAttrs: {
     "src/NzbDrone.Update.Test/Lidarr.Update.Test.csproj"
   ];
 
-  # https://github.com/NixOS/nixpkgs/pull/491217
-  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
-    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
-  ];
-
   dotnetFlags = [
     "--property:TargetFramework=net8.0"
     "--property:EnableAnalyzers=false"
