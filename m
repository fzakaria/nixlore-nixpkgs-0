From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uncover: 1.1.0 -> 1.2.1
Date: Sat, 23 May 2026 22:45:50 +0000
Message-ID: <523477.patch.7b83131834b7@nixpkgs.nixlore.dev>
In-Reply-To: <523477@nixpkgs.nixlore.dev>
References: <523477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523477/commits/7b83131834b74922c98fe4b963f44fe6bdeaa446
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/uncover/compare/v1.1.0...v1.2.1

Changelog:

- https://github.com/projectdiscovery/uncover/releases/tag/v1.2.0
- https://github.com/projectdiscovery/uncover/releases/tag/v1.2.1
---
 pkgs/by-name/un/uncover/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/un/uncover/package.nix b/pkgs/by-name/un/uncover/package.nix
index 3e78c3f0f62c..41fe96a1dbc7 100644
--- a/pkgs/by-name/un/uncover/package.nix
+++ b/pkgs/by-name/un/uncover/package.nix
@@ -7,16 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "uncover";
-  version = "1.1.0";
+  version = "1.2.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "uncover";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BRh25lvk3Zut5M6dedLuSET4514R9j0fUHmamw4rp5U=";
+    hash = "sha256-LFKCUBBgG7dTQhJF9iciyU7GTnQsO+ZdVCtaOnl+Et0=";
   };
 
-  vendorHash = "sha256-6TvPKp/P0v/ZJRGRICp77C/8FHupyr9Hy2+zlYc2HIU=";
+  vendorHash = "sha256-Pkpp2D3b3A5TQ8eXaOf6qKUY/bamdytmuqOVAozK9k0=";
 
   subPackages = [ "cmd/uncover" ];
 
@@ -29,8 +31,6 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
 
-  versionCheckProgramArg = "-version";
-
   meta = {
     description = "API wrapper to search for exposed hosts";
     longDescription = ''
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
       Currently, it supports shodan,shodan-internetdb, censys, and fofa search API.
     '';
     homepage = "https://github.com/projectdiscovery/uncover";
-    changelog = "https://github.com/projectdiscovery/uncover/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/projectdiscovery/uncover/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "uncover";
