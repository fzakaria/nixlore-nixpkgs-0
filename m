From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.99.0 -> 0.101.0
Date: Sun, 15 Nov 2026 12:49:23 +0000
Message-ID: <588585.patch.62b9432839d7@nixpkgs.nixlore.dev>
In-Reply-To: <588585@nixpkgs.nixlore.dev>
References: <588585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588585/commits/62b9432839d73e272aceff59edd006d58433ffa6
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/crush/2026-11-15.log

Changelog: https://github.com/charmbracelet/crush/releases/tag/v0.101.0
Diff: https://github.com/charmbracelet/crush/compare/v0.99.0...v0.101.0

Add `procps` to `nativeCheckInputs` on Linux so `TestServiceDetectsRealProcess`
can find `ps` in the Nix sandbox, and skip `TestServiceDetectsRealProcess` on
Darwin where unprivileged `ps` inside the sandbox lacks `procmod` permissions
to read full process paths (`KERN_PROCARGS2`) and truncates command names past
`MAXCOMLEN`.

Assisted-by: Crush (copilot/gemini-4-argon)
---
 pkgs/by-name/cr/crush/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index adbd52d5f374..3894cb2e98c8 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -6,22 +6,23 @@
   git,
   installShellFiles,
   nix-update-script,
+  procps,
   writableTmpDirAsHomeHook,
   versionCheckHook,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "crush";
-  version = "0.99.0";
+  version = "0.101.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S3YI+ZO/zogWUHp+Xiu/V9BiY1cVwgh7wxDDqz1iatg=";
+    hash = "sha256-Rm+RadbyZJbnp8mdTFurNkNMgVJd5MeBdEbnuS3vqaM=";
   };
 
-  vendorHash = "sha256-YwjbZrnZn/6aY8Yklu7fEoZnRF2uVicW32D49MA9AJE=";
+  vendorHash = "sha256-MME0AeBNRUxiNE4sOx5E5VsdxlpP8mvFPtYYWSEoakM=";
 
   ldflags = [
     "-s"
@@ -41,6 +42,9 @@ buildGo127Module (finalAttrs: {
         "TestGrepWithIgnoreFiles"
         "TestSearchImplementations"
         "TestDispatch_BinaryPassthroughExecutes"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        "TestServiceDetectsRealProcess"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
@@ -50,6 +54,9 @@ buildGo127Module (finalAttrs: {
   nativeCheckInputs = [
     git
     writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    procps
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
