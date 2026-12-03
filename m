From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrade-assistant: use dotnet 10
Date: Thu, 03 Dec 2026 07:54:52 +0000
Message-ID: <596950.patch.17f4b430d0d7@nixpkgs.nixlore.dev>
In-Reply-To: <596950@nixpkgs.nixlore.dev>
References: <596950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596950/commits/17f4b430d0d76f7f18dbcb817185805d60e53a9c
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upgrade-assistant/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upgrade-assistant/package.nix b/pkgs/by-name/up/upgrade-assistant/package.nix
index 9378f107232b..3b05dbad7f83 100644
--- a/pkgs/by-name/up/upgrade-assistant/package.nix
+++ b/pkgs/by-name/up/upgrade-assistant/package.nix
@@ -1,8 +1,16 @@
-{ lib, buildDotnetGlobalTool }:
+{
+  lib,
+  buildDotnetGlobalTool,
+  dotnetCorePackages,
+}:
+
 buildDotnetGlobalTool {
   pname = "upgrade-assistant";
   version = "1.0.518";
 
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.sdk_10_0;
+
   nugetHash = "sha256-VpesxikW1it/j/Wh4xj5Qj7mdfsgLljTuTJd2IzCHTk=";
 
   meta = {
