From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memos: 0.31.0 -> 26.11.3
Date: Sun, 29 Nov 2026 17:53:33 +0000
Message-ID: <595148.patch.9eebe4567347@nixpkgs.nixlore.dev>
In-Reply-To: <595148@nixpkgs.nixlore.dev>
References: <595148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595148/commits/9eebe4567347f3da06a8c588926dc3dcdc356f43
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memos/package.nix | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index 9031972991e9..6aab7e4d216f 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -14,12 +14,12 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "memos";
-  version = "0.31.0";
+  version = "26.11.3";
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "memos";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-O6r+M+T6zDr9getunGgNSXJlmt3ZsSwTCYoSpVgDcM4=";
+    rev = finalAttrs.version;
+    hash = "sha256-HuBKWmXUPxYSDoqb/o8d2FJxv1JkuvWHG9/CEW3rw00=";
   };
 
   memos-web = stdenvNoCC.mkDerivation (finalWebAttrs: {
@@ -30,7 +30,7 @@ buildGo127Module (finalAttrs: {
       inherit pnpm;
       sourceRoot = "${finalWebAttrs.src.name}/web";
       fetcherVersion = 4;
-      hash = "sha256-GkLRGTefn85bZ652/sW4xrBHZ6QsVn/cTBb7UoU8UQQ=";
+      hash = "sha256-O/eSTfkCln6DZdVnN4b9wnTxsEI840ps1gdbkkEWh3Y=";
     };
     pnpmRoot = "web";
     nativeBuildInputs = [
@@ -50,7 +50,7 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-AJkTk34kYa2I24F+naj9GX8b2YYhqTuK6i9MvDUoBU0=";
+  vendorHash = "sha256-YAB0wH4fDdHUIfhUdJ7A5becxLNYBwolOHi+uyWtPlE=";
 
   ldflags = [
     "-X github.com/usememos/memos/internal/version.Version=${finalAttrs.version}"
@@ -61,15 +61,14 @@ buildGo127Module (finalAttrs: {
     cp -r ${finalAttrs.memos-web} server/frontend/dist
   '';
 
-  checkFlags =
-    let
-      skippedTests = [
-        "TestEntrypointDoesNotLoopWhenTargetUIDIsRoot" # requires root
-        "TestUserWebhookSigningSecretLifecycle" # requires internet access for example.com
-        "TestDetectAttachmentMimeType" # REMOVE NEXT RELEASE: bug in test, fixed by https://github.com/usememos/memos/pull/6353
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+  skippedTests = [
+    "TestEntrypointDoesNotLoopWhenTargetUIDIsRoot" # requires root
+    "TestUserWebhookSigningSecretLifecycle" # requires internet access for example.com
+    "TestDevelopmentVersion" # git commit release tests (not usefull)
+    "TestPreviousReleaseImage" # git tag checks various versions (not usefull)
+  ];
+
+  checkFlags = [ "-skip=^${builtins.concatStringsSep "$|^" finalAttrs.skippedTests}$" ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
