From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Mon, 23 Nov 2026 08:54:16 +0000
Message-ID: <592026.patch.c516e886de08@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/c516e886de0842d1b5d2577fe6442e6ca7115c50
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index e7bc9e80cbfd..352140e80311 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -119,11 +119,17 @@ let
       dotnetSelfContainedBuild = selfContainedBuild;
       dotnetUseAppHost = useAppHost;
 
+      # https://github.com/microsoft/vstest/issues/16758
+      dotnetTestFlags =
+        lib.optional (
+          stdenvNoCC.buildPlatform.isDarwin && finalAttrs.__darwinAllowLocalNetworking or false
+        ) "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+        ++ dotnetTestFlags;
+
       inherit
         enableParallelBuilding
         dotnetRestoreFlags
         dotnetBuildFlags
-        dotnetTestFlags
         dotnetInstallFlags
         dotnetPackFlags
         dotnetFlags
