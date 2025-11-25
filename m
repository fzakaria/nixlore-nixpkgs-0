From: "Robin" <github@spampert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-ef: 9.0.9 -> 10.0.0
Date: Tue, 25 Nov 2025 08:25:15 +0000
Message-ID: <464839.patch.504ff65b4e47@nixpkgs.nixlore.dev>
In-Reply-To: <464839@nixpkgs.nixlore.dev>
References: <464839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464839/commits/504ff65b4e47ab112e0e602c23fe76d10bc8dfd4
X-GitHub-Login: SemtexError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-ef/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
index a8ab26ca3ad4..bfb75f305c46 100644
--- a/pkgs/by-name/do/dotnet-ef/package.nix
+++ b/pkgs/by-name/do/dotnet-ef/package.nix
@@ -1,10 +1,17 @@
-{ buildDotnetGlobalTool, lib }:
+{
+  lib,
+  buildDotnetGlobalTool,
+  dotnetCorePackages,
+}:
 
 buildDotnetGlobalTool {
   pname = "dotnet-ef";
-  version = "9.0.9";
+  version = "10.0.0";
 
-  nugetHash = "sha256-2CX7bgn3Avp8zDStkYgip7yNJaZ6T0QITvFj63m1+E0=";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+
+  nugetHash = "sha256-GcWo4MARlrq2sWmjJ+zgaTWpMd4kfyQyTNUj4ufG8qg=";
 
   meta = {
     description = "Tools to help with design-time development tasks";
@@ -16,7 +23,7 @@ buildDotnetGlobalTool {
     homepage = "https://learn.microsoft.com/en-us/ef/core/cli/dotnet";
     changelog = "https://learn.microsoft.com/en-us/ef/core/what-is-new/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lostmsu ];
+    maintainers = with lib.maintainers; [ lostmsu semtexerror ];
     mainProgram = "dotnet-ef";
   };
 }
