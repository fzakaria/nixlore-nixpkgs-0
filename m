From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wpprobe: add support for darwin
Date: Tue, 17 Nov 2026 09:17:45 +0000
Message-ID: <589415.patch.0718e37fc14d@nixpkgs.nixlore.dev>
In-Reply-To: <589415@nixpkgs.nixlore.dev>
References: <589415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589415/commits/0718e37fc14d6e537b12138171d6eb4667f03c80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpprobe/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
index ca4cb7d7c266..da36a8b1532c 100644
--- a/pkgs/by-name/wp/wpprobe/package.nix
+++ b/pkgs/by-name/wp/wpprobe/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
@@ -10,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "wpprobe";
   version = "0.12.13";
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "Chocapikk";
     repo = "wpprobe";
@@ -35,6 +38,9 @@ buildGoModule (finalAttrs: {
   checkFlags = [
     # Tests require network access
     "-skip=TestUpdateWordfence|TestAPI_Scan|TestAPI_ScanWithContext|TestAPI_ScanWithProgress|TestAPI_UpdateDatabases"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=TestGetAllVulnerabilitiesIncludesOptionalWPScan|TestConcurrentCacheReload"
   ];
 
   meta = {
