From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharpier: 1.3.0 -> 1.4.2
Date: Tue, 01 Dec 2026 13:20:35 +0000
Message-ID: <596103.patch.d1386b74214f@nixpkgs.nixlore.dev>
In-Reply-To: <596103@nixpkgs.nixlore.dev>
References: <596103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596103/commits/d1386b74214f410aef6c042944c85500e921095a
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index 6731cf7c7c12..1e2dcad6fc37 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -1,11 +1,18 @@
-{ buildDotnetGlobalTool, lib }:
+{
+  buildDotnetGlobalTool,
+  lib,
+  dotnetCorePackages,
+}:
 
 buildDotnetGlobalTool {
   pname = "csharpier";
-  version = "1.3.0";
+  version = "1.4.2";
   executables = "csharpier";
 
-  nugetHash = "sha256-hwieEoQTcATyKZIZ7CQSWANPBv+pEShg6cDXU5EIexU=";
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
+
+  nugetHash = "sha256-oUqMa388z2Ni4Q3E1pBIVdRwoRVQ5D+3z9WpQ1qops0=";
 
   meta = {
     description = "Opinionated code formatter for C#";
