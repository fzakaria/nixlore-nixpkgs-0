From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chaos: modernize
Date: Sun, 23 Aug 2026 09:21:59 +0000
Message-ID: <555689.patch.cc50827fa05c@nixpkgs.nixlore.dev>
In-Reply-To: <555689@nixpkgs.nixlore.dev>
References: <555689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555689/commits/cc50827fa05c86bfe31ff7a10e7a8bfa669205b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chaos/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chaos/package.nix b/pkgs/by-name/ch/chaos/package.nix
index 0fd48e65d256..1d42ed5c416b 100644
--- a/pkgs/by-name/ch/chaos/package.nix
+++ b/pkgs/by-name/ch/chaos/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "chaos";
   version = "0.5.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "chaos-client";
@@ -20,10 +22,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/chaos/" ];
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -32,7 +31,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Tool to communicate with Chaos DNS API";
     homepage = "https://github.com/projectdiscovery/chaos-client";
-    changelog = "https://github.com/projectdiscovery/chaos-client/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/projectdiscovery/chaos-client/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "chaos";
