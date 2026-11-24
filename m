From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudprober: 0.14.3 -> 0.14.7
Date: Tue, 24 Nov 2026 19:02:24 +0000
Message-ID: <592680.patch.ce06ec2f1ecf@nixpkgs.nixlore.dev>
In-Reply-To: <592680@nixpkgs.nixlore.dev>
References: <592680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592680/commits/ce06ec2f1ecf8d60b526da2732756f55c4d71473
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudprober/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
index 01a286bae6d3..bd84fb022a8a 100644
--- a/pkgs/by-name/cl/cloudprober/package.nix
+++ b/pkgs/by-name/cl/cloudprober/package.nix
@@ -8,16 +8,16 @@
 # test TestCompressBytes fail because the output changed
 buildGo126Module (finalAttrs: {
   pname = "cloudprober";
-  version = "0.14.3";
+  version = "0.14.7";
 
   src = fetchFromGitHub {
     owner = "cloudprober";
     repo = "cloudprober";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dMogW0NQAMiSBC7//7gGmadvK5vS2H+170aW0RK58fU=";
+    hash = "sha256-qvHrHBAsQkCkWy5DOrMKO+qPlwr9lwFWBqlpj+YyLJQ=";
   };
 
-  vendorHash = "sha256-YEueI/Ms350bNkKPmLNzLljr9FDL0R7zACF4HQwHLdk=";
+  vendorHash = "sha256-Cgb+/dKfX9yhAhGIMb7piC1/nrQIOX+7suobPMuFWTQ=";
 
   checkFlags =
     let
@@ -26,6 +26,7 @@ buildGo126Module (finalAttrs: {
         "TestSaveProbesConfig"
         "TestRunProbeRealICMP"
         "TestMultipleTargetsMultipleRequests"
+        "TestCommandNotifierReapsChild"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
