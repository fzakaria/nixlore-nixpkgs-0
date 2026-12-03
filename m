From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pbm: use dotnet 10
Date: Thu, 03 Dec 2026 07:51:47 +0000
Message-ID: <596947.patch.0ed475393821@nixpkgs.nixlore.dev>
In-Reply-To: <596947@nixpkgs.nixlore.dev>
References: <596947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596947/commits/0ed475393821232c444fa43c961b1e37be6497e1
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pbm/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pb/pbm/package.nix b/pkgs/by-name/pb/pbm/package.nix
index e6e5f50bd4a5..0f364eeff04e 100644
--- a/pkgs/by-name/pb/pbm/package.nix
+++ b/pkgs/by-name/pb/pbm/package.nix
@@ -1,9 +1,16 @@
-{ buildDotnetGlobalTool, lib }:
+{
+  buildDotnetGlobalTool,
+  dotnetCorePackages,
+  lib,
+}:
 
 buildDotnetGlobalTool {
   pname = "pbm";
   version = "1.5.2";
 
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.sdk_10_0;
+
   nugetHash = "sha256-bEx2jOfdqAQ8hVbwnjfT6UizNeVK9DUPbddiomBKdxs=";
 
   meta = {
