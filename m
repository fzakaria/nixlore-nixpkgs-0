From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] rocmPackages_10.rocr-debug-agent: init at 10.1
Date: Tue, 27 Oct 2026 04:25:58 +0000
Message-ID: <579517.patch.5d57d4f2aa97@nixpkgs.nixlore.dev>
In-Reply-To: <579517@nixpkgs.nixlore.dev>
References: <579517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579517/commits/5d57d4f2aa97e1f68d0a017ac34d4fcd50ff3987
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocr-debug-agent copy from the previous commit
to ROCm 10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.{rocdbgapi,rocr-debug-agent}: move to rocm-systems
monorepo":

ROCdbgapi and rocr_debug_agent moved into the rocm-systems monorepo in
ROCm 10. Switch both to the sparse-checkout source (projects/<name> +
shared) at the therock-10.1 tag.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix       |  2 ++
 .../rocm-modules/10/rocr-debug-agent/default.nix   | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index f10765a04559..03ea95c9224f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -94,6 +94,8 @@ let
 
       rocdbgapi = self.callPackage ./rocdbgapi { };
 
+      rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       half = self.callPackage ./half { };
diff --git a/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix
index a153ff75e284..b134c42718a4 100644
--- a/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/10/rocr-debug-agent/default.nix
@@ -12,14 +12,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocr-debug-agent";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocr_debug_agent";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-w2Zg4kpuKy68DkVGsBTUsjRZoV/Y/Z3Q8s0oSIR3Ask=";
+    # rocr_debug_agent lives in the rocm-systems monorepo since ROCm 10
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocr-debug-agent"
+      "shared"
+    ];
+    hash = "sha256-WpBG1ogF161EM3tgXnVGstyDBdCmTXQPUPnkZF1eF3A=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocr-debug-agent";
 
   nativeBuildInputs = [
     cmake
