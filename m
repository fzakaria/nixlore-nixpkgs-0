From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pprof: 0-unstable-2026-03-02 -> 0-unstable-2026-09-03
Date: Fri, 04 Sep 2026 10:52:09 +0000
Message-ID: <559856.patch.013f5f07cac6@nixpkgs.nixlore.dev>
In-Reply-To: <559856@nixpkgs.nixlore.dev>
References: <559856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559856/commits/013f5f07cac6c6c19dfe32a5c40f9a471c13f9a8
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pprof/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
index e10bfadc38f1..9448c69cfd7d 100644
--- a/pkgs/by-name/pp/pprof/package.nix
+++ b/pkgs/by-name/pp/pprof/package.nix
@@ -7,15 +7,17 @@
 
 buildGoModule {
   pname = "pprof";
-  version = "0-unstable-2026-03-02";
+  version = "0-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "pprof";
-    rev = "a15ffb7f9dccb95074ad153aef0f1fcbb01e61e3";
-    hash = "sha256-l+D7wbu+Nu8ePmDvhfDgOnu8jcn6mH9Wt3aUPOK+LsM=";
+    rev = "d6c3cb2f37ec22719bbaf5eb031d9a46635cb5b2";
+    hash = "sha256-2LflblPAds0JRZZPvxW986cgXCMV+R3qikLt9w+9vU0=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     libllvm
   ];
@@ -51,6 +53,9 @@ buildGoModule {
       This is not an official Google product.
     '';
     mainProgram = "pprof";
-    maintainers = with lib.maintainers; [ hzeller ];
+    maintainers = with lib.maintainers; [
+      hzeller
+      lromor
+    ];
   };
 }
