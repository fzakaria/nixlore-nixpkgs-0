From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scion: 0.12.0 -> 0.15.1
Date: Wed, 12 Aug 2026 16:55:10 +0000
Message-ID: <551948.patch.b07e558c7f5b@nixpkgs.nixlore.dev>
In-Reply-To: <551948@nixpkgs.nixlore.dev>
References: <551948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551948/commits/b07e558c7f5bd691ee74b3b124fb0822b9f4b50f
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scionproto/scion/compare/v0.12.0...v0.15.1

- Exclude private/underlay/ebpf from build, which requires development
build mode.
- Set __structuredAttrs
- Set __darwinAllowLocalNetworking, for tests
- Upstream adjusts the test suite with longer timeouts¹ and excluding a
time-sensitive test (TestAcceptLoopParallelism²) when running in CI, which
it detects by checking the environment for the presence of the CI
environment variable.  Parameterize this via ciMode attr, which the
caller can override if they wish to build and run the tests locally.

¹: https://github.com/scionproto/scion/blob/bb10ec5e2e60c2691ae4e93f821f66e93272688a/pkg/grpc/dialer_test.go#L128-L130
²: https://github.com/scionproto/scion/blob/bb10ec5e2e60c2691ae4e93f821f66e93272688a/pkg/snet/squic/net_test.go#L43-L46

Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/sc/scion/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 4b0fd2a7eabb..e9d052067ea0 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -4,25 +4,32 @@
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
+  ciMode ? true, # Override to false to run time-sensitive tests locally
 }:
 buildGoModule (finalAttrs: {
   pname = "scion";
 
-  version = "0.12.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "scionproto";
     repo = "scion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J51GIQQhS623wFUU5dI/TwT2rkDH69518lpdCLZ/iM0=";
+    hash = "sha256-UQgCjX9xYClsBviNwCmxHXAJ7MNce7olpzaCM2ybuc0=";
   };
 
-  vendorHash = "sha256-Ew/hQM8uhaM89sCcPKUBbiGukDq3h5x+KID3w/8BDHg=";
+  __structuredAttrs = true;
+
+  # Tests bind to localhost
+  __darwinAllowLocalNetworking = true;
+
+  vendorHash = "sha256-A9K2/bWYUdMA8ypSisxk4NMOavHz51FaHEaxahz+0ek=";
 
   excludedPackages = [
     "acceptance"
     "demo"
     "tools"
+    "private/underlay/ebpf"
     "pkg/private/xtest/graphupdater"
   ];
 
@@ -38,6 +45,11 @@ buildGoModule (finalAttrs: {
 
   doCheck = true;
 
+  # Upstream disables time-sensitive tests and adjusts timeouts in CI
+  preCheck = lib.optionalString ciMode ''
+    export CI=42
+  '';
+
   tags = [ "sqlite_mattn" ];
 
   passthru = {
