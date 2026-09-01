From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marksman: fix build in darwin sandbox
Date: Tue, 01 Sep 2026 06:08:23 +0000
Message-ID: <558688.patch.eac5c1a39f7b@nixpkgs.nixlore.dev>
In-Reply-To: <558688@nixpkgs.nixlore.dev>
References: <558688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558688/commits/eac5c1a39f7b6ffd6f85cfc50c1f224054b657dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPv4 mapped IPv6 addresses are not recognized by localhost sandbox rule:

https://github.com/NixOS/nix/pull/11270#issuecomment-3936740134

This patch forces dotnet test env to use IPv4, avoiding the problematic
situation. This is inspired by a similar workaround for java sandbox
from:

https://github.com/anthropic-experimental/sandbox-runtime/blob/bcad38810efcc2b7342bbc6ec26d15b7bbbabcfb/src/sandbox/macos-sandbox-utils.ts#L1098
(cherry picked from commit e1c6a14f9b09e7ce5276b24dd644eadfd3da05a9)
---
 pkgs/by-name/ma/marksman/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index 5523d8eeacc1..a43773f7135a 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -4,6 +4,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   nix-update-script,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -29,6 +30,12 @@ buildDotnetModule (finalAttrs: {
 
   doCheck = true;
   testProjectFile = "Tests/Tests.fsproj";
+  # __darwinAllowLocalNetworking is not working with IPv4-mapped IPv6.
+  # See: https://github.com/NixOS/nix/pull/11270#issuecomment-3936740134
+  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--environment"
+    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
 
   nugetDeps = ./deps.json;
 
