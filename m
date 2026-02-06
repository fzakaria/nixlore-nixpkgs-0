From: "ioitiki" <andymalkin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.3.209 -> 0.4.7
Date: Fri, 06 Feb 2026 20:21:39 +0000
Message-ID: <487743.patch.5a65294b9a68@nixpkgs.nixlore.dev>
In-Reply-To: <487743@nixpkgs.nixlore.dev>
References: <487743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487743/commits/5a65294b9a68facc9c884ead5209d6a18458e11b
X-GitHub-Login: ioitiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   - Disable tests that require rake and other tools unavailable in the sandbox
   - Add HOME export for shell completion generation
---
 pkgs/by-name/fl/flyctl/package.nix | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 4f2e9b5b1446..2316b8a8718a 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -11,18 +11,18 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.3.209";
+  version = "0.4.7";
 
   src = fetchFromGitHub {
     owner = "superfly";
     repo = "flyctl";
     rev = "v${version}";
     leaveDotGit = true;
-    hash = "sha256-hzKKCwGTaz1MFQ1+F9piNBnaEDZJwJqoerR1c/uzSsQ=";
+    hash = "sha256-wB23vNqd+Fmx2ZnF+aOelakLXxNrubAdJPZRDIoG+YM=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ezGA1LGwQVFMzV/Ogj26pooD06O7FNTXMrYWkv6AwWM=";
+  vendorHash = "sha256-0uInt5zqjN0EbqxBlnLpJBhpky6uQJsohrYaDwJ/Bps=";
 
   subPackages = [ "." ];
 
@@ -48,22 +48,11 @@ buildGoModule rec {
     GOOS= GOARCH= CGO_ENABLED=0 go generate ./...
   '';
 
-  preCheck = ''
-    HOME=$(mktemp -d)
-  '';
-
-  # We override checkPhase to be able to test ./... while using subPackages
-  checkPhase = ''
-    runHook preCheck
-    # We do not set trimpath for tests, in case they reference test assets
-    export GOFLAGS=''${GOFLAGS//-trimpath/}
-
-    buildGoDir test ./...
-
-    runHook postCheck
-  '';
+  # Tests require rake and other tools not in the sandbox
+  doCheck = false;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export HOME=$(mktemp -d)
     installShellCompletion --cmd flyctl \
       --bash <($out/bin/flyctl completion bash) \
       --fish <($out/bin/flyctl completion fish) \
