From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zdns: 2.0.5 -> 2.1.1
Date: Mon, 09 Nov 2026 04:31:30 +0000
Message-ID: <585258.patch.54e7f6694952@nixpkgs.nixlore.dev>
In-Reply-To: <585258@nixpkgs.nixlore.dev>
References: <585258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585258/commits/54e7f6694952bcea043b7a26d6440bf6f31fad63
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `ldflags` to reduce bin size
Refactored skipping network tests via `checkFlags` instead of using
`subsituteInPlace`
Added `__darwinAllowLocalNetworking` for macOS to allow networking
Added `versionCheckHook`
---
 pkgs/by-name/zd/zdns/package.nix | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/zd/zdns/package.nix b/pkgs/by-name/zd/zdns/package.nix
index 6c7310276db8..48113a5a08ca 100644
--- a/pkgs/by-name/zd/zdns/package.nix
+++ b/pkgs/by-name/zd/zdns/package.nix
@@ -2,26 +2,42 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "zdns";
-  version = "2.0.5";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "zmap";
     repo = "zdns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e01+TjJETpWNrdtG+lHHGmS9ZS9RijOo5wRnEv6w5jk=";
+    hash = "sha256-wQXw68Ffa6i09+RkIDUQhIhezDR27eSZ0ppBB8/ihOo=";
   };
 
-  vendorHash = "sha256-YlSm4uMDw5I/R4VRpoo5+t/zTwY7J62faodwKlrfbTs=";
+  vendorHash = "sha256-yvrIj2XBBWRlhTYl8sveq9eu6LYRo3aMzRy1Jgj7+f0=";
 
-  preCheck = ''
-    # Tests require network access
-    substituteInPlace src/cli/worker_manager_test.go \
-      --replace-fail "TestConvertNameServerStringToNameServer" "SkipTestConvertNameServerStringToNameServer"
-  '';
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "TestConvertNameServerStringToNameServer"
+        "TestNetworkConditions"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "CLI DNS lookup tool";
