From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hugo: fix tests with git in nativeCheckInputs
Date: Sat, 21 Mar 2026 14:51:52 +0000
Message-ID: <501960.patch.d117a7eeb2dc@nixpkgs.nixlore.dev>
In-Reply-To: <501960@nixpkgs.nixlore.dev>
References: <501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501960/commits/d117a7eeb2dc5c484a5650c3e5ce87ae39448575
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 95384f923702..200458d0add5 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -7,6 +7,7 @@
   buildPackages,
   versionCheckHook,
   nix-update-script,
+  git,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,8 +26,6 @@ buildGoModule (finalAttrs: {
   checkFlags =
     let
       skippedTestPrefixes = [
-        # Workaround for "failed to load modules"
-        "TestCommands/mod"
         # Server tests are flaky, at least in x86_64-darwin. See #368072
         # We can try testing again after updating the `httpget` helper
         # ref: https://github.com/gohugoio/hugo/blob/v0.140.1/main_test.go#L220-L233
@@ -46,6 +45,10 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = [
+    git
+  ];
+
   ldflags = [
     "-s"
     "-w"
