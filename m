From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copacetic: 0.14.2 -> 0.15.0
Date: Thu, 10 Dec 2026 23:14:37 +0000
Message-ID: <600549.patch.8ce9b3e30789@nixpkgs.nixlore.dev>
In-Reply-To: <600549@nixpkgs.nixlore.dev>
References: <600549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600549/commits/8ce9b3e30789a0ff14a1837d0b72079523a2ec34
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build on aarch64-linux, where TestLogPipe failed
intermittently due to a 10ms timeout; 0.15.0 makes that test
deterministic. TestReconcilePreservesSpecialModeBits, new in this
release, needs to set setuid/setgid bits, which the sandbox forbids.

Changelog: https://github.com/project-copacetic/copacetic/releases/tag/v0.15.0

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/co/copacetic/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
index f1462d0ad0f8..d34621ff4a81 100644
--- a/pkgs/by-name/co/copacetic/package.nix
+++ b/pkgs/by-name/co/copacetic/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "copacetic";
-  version = "0.14.2";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "project-copacetic";
     repo = "copacetic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MH3HSbJ+/5vjUrjFZQVf4Qv2+qAezOShxfkAoCJMnFU=";
+    hash = "sha256-iPaGc0X+e+NQqChyMID3QC5E3OnVaS6exzUZ5Cfa/pk=";
   };
 
-  vendorHash = "sha256-RKqaIwGDZj91lfbEJHcnG8RhIrixtR0VtieCfZD/rns=";
+  vendorHash = "sha256-s30nN8mTKJJ5UrqYGNxtqwyqy0joUq7iKQAZ/IUn0+8=";
 
   excludedPackages = [
     "integration/..."
@@ -69,6 +69,8 @@ buildGoModule (finalAttrs: {
         "TestGenerateToStdout"
         "TestCustomBuildPatching"
         "TestNodeJSPatching"
+        # Setting setuid/setgid bits is not permitted in the sandbox
+        "TestReconcilePreservesSpecialModeBits"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
