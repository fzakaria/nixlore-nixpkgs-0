From: "paul" <423357+toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] entire: build git-remote-entire, add toothbrush as maintainer
Date: Thu, 22 Oct 2026 04:43:27 +0000
Message-ID: <577185.patch.9e649a758387@nixpkgs.nixlore.dev>
In-Reply-To: <577185@nixpkgs.nixlore.dev>
References: <577185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577185/commits/9e649a75838710689f0f079f8084530d30f4d0c6
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-remote-entire is the remote helper for entire:// clone URLs. It
ships next to the main binary in upstream releases, and `git clone
entire://...` fails without it on PATH.

Its tests start httptest servers on localhost, which the darwin
sandbox blocks, so allow local networking there.

toothbrush works on the project upstream.

Assisted-by: Claude Code (claude-mythos-5-1)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/en/entire/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index ff99cb8a28a9..077756e14f6e 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -22,7 +22,10 @@ buildGo127Module (finalAttrs: {
 
   vendorHash = "sha256-SgjJ2+eXUzN5YAafVII7Lgj9i2s1JDRBLanNNvhP0gA=";
 
-  subPackages = [ "cmd/entire" ];
+  subPackages = [
+    "cmd/entire"
+    "cmd/git-remote-entire"
+  ];
 
   ldflags = [
     "-s"
@@ -37,6 +40,9 @@ buildGo127Module (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # git-remote-entire tests bind localhost via httptest
+  __darwinAllowLocalNetworking = true;
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd entire \
       --bash <($out/bin/entire completion bash) \
@@ -60,6 +66,7 @@ buildGo127Module (finalAttrs: {
       iamanaws
       sheeeng
       squishykid
+      toothbrush
     ];
     mainProgram = "entire";
   };
