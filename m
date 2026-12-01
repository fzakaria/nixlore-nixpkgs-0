From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsharplint: 0.27.0 -> 0.27.2
Date: Tue, 01 Dec 2026 13:45:33 +0000
Message-ID: <596113.patch.df6ab7772d91@nixpkgs.nixlore.dev>
In-Reply-To: <596113@nixpkgs.nixlore.dev>
References: <596113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596113/commits/df6ab7772d9107986af19c36c54b605851037cd2
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsharplint/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsharplint/package.nix b/pkgs/by-name/fs/fsharplint/package.nix
index 679d65435bb4..a493aa2f4a31 100644
--- a/pkgs/by-name/fs/fsharplint/package.nix
+++ b/pkgs/by-name/fs/fsharplint/package.nix
@@ -1,15 +1,17 @@
 {
   buildDotnetGlobalTool,
   lib,
+  dotnetCorePackages,
 }:
 
 buildDotnetGlobalTool {
   pname = "fsharplint";
   nugetName = "dotnet-fsharplint";
-  version = "0.27.0";
+  version = "0.27.2";
   executables = "dotnet-fsharplint";
-  nugetHash = "sha256-VXgCDoQad1p8K1zyw4ZynqwX8UB7F6NLXh13DafzYGw=";
-  useDotnetFromEnv = true;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.sdk_10_0;
+  nugetHash = "sha256-OVA/e/VD7pkWvHe0ZlBFD+xPw9AiZM0qf3TRWfrcRu4=";
   strictDeps = true;
   __structuredAttrs = true;
   meta = {
