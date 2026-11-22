From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.81.0 -> 0.82.0
Date: Sun, 22 Nov 2026 04:03:44 +0000
Message-ID: <591580.patch.9bc3947e953d@nixpkgs.nixlore.dev>
In-Reply-To: <591580@nixpkgs.nixlore.dev>
References: <591580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591580/commits/9bc3947e953d19340966e85ff90fca310b16d6a1
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.82.0 URL-status tests bind TCP listeners on loopback. Allow Darwin
builds to use local networking so the tests can run under the Nix sandbox

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.3
---
 pkgs/by-name/wo/worktrunk/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 5760a70821e7..11e2a787d31f 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.81.0";
+  version = "0.82.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sgim8WgH5nGr1GhSZRtwkRu87b/S2W9gp7eHgtTGBAo=";
+    hash = "sha256-Zrgjcw9n3UIbw5hMl/2XSwD3YdOhE7sY1OqlJstS/mk=";
   };
 
-  cargoHash = "sha256-cJ5rd4+5IIxuUTWWAe5DF2cDU+lyZVMUq+l+I029peU=";
+  cargoHash = "sha256-1jCoKyc9THLGpS5vDD4c/ZbopAIfMjXodW5PQlBSrqM=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
@@ -57,6 +57,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/wt config shell completions zsh)
   '';
 
+  # URL status tests bind to loopback addresses.
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     gitMinimal
     # shell_exec and signal_forwarder tests run python3 as a child process
