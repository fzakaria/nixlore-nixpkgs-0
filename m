From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asnmap: modernize
Date: Sun, 23 Aug 2026 12:09:50 +0000
Message-ID: <555724.patch.ac6855248eeb@nixpkgs.nixlore.dev>
In-Reply-To: <555724@nixpkgs.nixlore.dev>
References: <555724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555724/commits/ac6855248eebdc945189217236341aefd87e3c93
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asnmap/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/as/asnmap/package.nix b/pkgs/by-name/as/asnmap/package.nix
index b1b62ed4a05e..8a7d780da513 100644
--- a/pkgs/by-name/as/asnmap/package.nix
+++ b/pkgs/by-name/as/asnmap/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "asnmap";
   version = "1.1.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "asnmap";
@@ -17,10 +19,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-bSpMYQvrlR9T06dYF8gaTZmMAp6Gnb2cfsYCUes7i2s=";
 
-  ldflags = [
-    "-w"
-    "-s"
-  ];
+  ldflags = [ "-s" ];
 
   # Tests require network access
   doCheck = false;
@@ -28,7 +27,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Tool to gather network ranges using ASN information";
     homepage = "https://github.com/projectdiscovery/asnmap";
-    changelog = "https://github.com/projectdiscovery/asnmap/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/projectdiscovery/asnmap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "asnmap";
