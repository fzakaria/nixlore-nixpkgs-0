From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: only disable __noChroot on linux
Date: Thu, 09 Apr 2026 05:45:35 +0000
Message-ID: <508189.patch.0648a6b3063c@nixpkgs.nixlore.dev>
In-Reply-To: <508189@nixpkgs.nixlore.dev>
References: <508189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508189/commits/0648a6b3063c7858fdda439254ffc1fc05af7bc9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2834b1a7590bc73f2881343d93ec170e06cf4ae7)
---
 pkgs/by-name/gi/github-runner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index c4450a453116..2d942c3416da 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -157,7 +157,7 @@ buildDotnetModule (finalAttrs: {
 
   # tests fail with sandboxing under darwin
   __darwinAllowLocalNetworking = true;
-  __noChroot = true;
+  __noChroot = stdenv.hostPlatform.isDarwin;
 
   # Fully qualified name of disabled tests
   disabledTests = [
