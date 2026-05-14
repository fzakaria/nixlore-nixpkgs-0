From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scip: 0.6.1 -> 0.7.1
Date: Thu, 14 May 2026 16:51:49 +0000
Message-ID: <520149.patch.8f1bccfb21ef@nixpkgs.nixlore.dev>
In-Reply-To: <520149@nixpkgs.nixlore.dev>
References: <520149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520149/commits/8f1bccfb21efbc74d2b1d0486b4a69d27df7a43d
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scip/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sc/scip/package.nix b/pkgs/by-name/sc/scip/package.nix
index b3f2324fb0b9..63dc3cecd667 100644
--- a/pkgs/by-name/sc/scip/package.nix
+++ b/pkgs/by-name/sc/scip/package.nix
@@ -10,16 +10,20 @@
 
 buildGo125Module (finalAttrs: {
   pname = "scip";
-  version = "0.6.1";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "scip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l68xhOMgwt+ySChk7BCyklcuC6r51GgobAg3lRLvOCU=";
+    hash = "sha256-lpzGrTvWUXUFfmyn5z4rsqJEcAOA8D1qfN1assRAdn4=";
   };
 
-  vendorHash = "sha256-8HgeG/SXkM7ptOwKSi/PUH3VySxFqqoIpXI7bZtbO4A=";
+  vendorHash = "sha256-ARfsSW/d2bb4Lp6hedSmMerr3LrkuTfUCi569hI6eYY=";
+
+  subPackages = [ "cmd/scip" ];
+
+  env.GOWORK = "off";
 
   ldflags = [
     "-s"
@@ -28,15 +32,6 @@ buildGo125Module (finalAttrs: {
 
   nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
 
-  checkFlags =
-    let
-      skippedTests = [
-        "TestParseCompat" # could not locate sample indexes directory starting from parents of working directory
-        "TestParseSymbol_ZeroAllocationsIfMemoryAvailable"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
   __darwinAllowLocalNetworking = true;
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
