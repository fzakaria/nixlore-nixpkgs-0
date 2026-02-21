From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-ef: 9.0.9 -> 10.0.0
Date: Sat, 21 Feb 2026 17:09:46 +0000
Message-ID: <492819.patch.d3dcbbacc04d@nixpkgs.nixlore.dev>
In-Reply-To: <492819@nixpkgs.nixlore.dev>
References: <492819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492819/commits/d3dcbbacc04ddc814e659320ae19068bdbcf3582
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e6162f71cf114b224416bc8dd953de3d4f8b535)
---
 pkgs/by-name/do/dotnet-ef/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
index a8ab26ca3ad4..9939e6263d7a 100644
--- a/pkgs/by-name/do/dotnet-ef/package.nix
+++ b/pkgs/by-name/do/dotnet-ef/package.nix
@@ -1,10 +1,16 @@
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
+
+  nugetHash = "sha256-GcWo4MARlrq2sWmjJ+zgaTWpMd4kfyQyTNUj4ufG8qg=";
 
   meta = {
     description = "Tools to help with design-time development tasks";
