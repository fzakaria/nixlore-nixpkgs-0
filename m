From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] marksman: drop redundant dotnetTestFlags
Date: Mon, 23 Nov 2026 08:54:21 +0000
Message-ID: <592026.patch.2458f8b7c118@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026/commits/2458f8b7c11882f5be12eda8dc7dd10ea9a2d52e
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marksman/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index a43773f7135a..5523d8eeacc1 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -4,7 +4,6 @@
   buildDotnetModule,
   dotnetCorePackages,
   nix-update-script,
-  stdenv,
   versionCheckHook,
 }:
 
@@ -30,12 +29,6 @@ buildDotnetModule (finalAttrs: {
 
   doCheck = true;
   testProjectFile = "Tests/Tests.fsproj";
-  # __darwinAllowLocalNetworking is not working with IPv4-mapped IPv6.
-  # See: https://github.com/NixOS/nix/pull/11270#issuecomment-3936740134
-  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--environment"
-    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
-  ];
 
   nugetDeps = ./deps.json;
 
