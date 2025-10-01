From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vacuum-go: fix populate version
Date: Wed, 01 Oct 2025 21:37:11 +0000
Message-ID: <447837.patch.535a331233e6@nixpkgs.nixlore.dev>
In-Reply-To: <447837@nixpkgs.nixlore.dev>
References: <447837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447837/commits/535a331233e6362a5727d8418c7fc73436c60a40
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vacuum-go/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vacuum-go/package.nix b/pkgs/by-name/va/vacuum-go/package.nix
index e5f6bb56ceea..e478efc3e616 100644
--- a/pkgs/by-name/va/vacuum-go/package.nix
+++ b/pkgs/by-name/va/vacuum-go/package.nix
@@ -15,6 +15,8 @@ buildGoModule (finalAttrs: {
     # using refs/tags because simple version gives: 'the given path has multiple possibilities' error
     tag = "v${finalAttrs.version}";
     hash = "sha256-vsdSRsfGXjWlYxl3a6cGWJ7IadLP7KIM3lFkUlboTj4=";
+    # needed to set the proper version
+    leaveDotGit = true;
   };
 
   vendorHash = "sha256-+GkxN20mZD/ZBTCjmjiDcEAJix2Ssn9HsNrUtQkrI18=";
@@ -23,10 +25,12 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=v${finalAttrs.version}"
   ];
 
-  subPackages = [ "./vacuum.go" ];
+  # separate module (another main package)
+  excludedPackages = [ "./plugin/sample" ];
+  # require plugin/sample
+  checkFlags = [ "-skip=^TestApplyRules_TestRules_Custom_JS|^Test_Issue486$" ];
 
   passthru = {
     tests.version = testers.testVersion {
