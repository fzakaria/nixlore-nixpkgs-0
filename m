From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: only disable __noChroot on linux
Date: Wed, 08 Apr 2026 17:26:34 +0000
Message-ID: <508010.patch.2834b1a7590b@nixpkgs.nixlore.dev>
In-Reply-To: <508010@nixpkgs.nixlore.dev>
References: <508010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508010/commits/2834b1a7590bc73f2881343d93ec170e06cf4ae7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-runner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index dbb64c1406c4..4e032f8f44df 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -159,7 +159,7 @@ buildDotnetModule (finalAttrs: {
 
   # tests fail with sandboxing under darwin
   __darwinAllowLocalNetworking = true;
-  __noChroot = true;
+  __noChroot = stdenv.hostPlatform.isDarwin;
 
   # Fully qualified name of disabled tests
   disabledTests = [
