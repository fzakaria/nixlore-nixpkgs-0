From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactop: fix build on Darwin
Date: Mon, 13 Jul 2026 23:40:35 +0000
Message-ID: <541630.patch.c0984aabedab@nixpkgs.nixlore.dev>
In-Reply-To: <541630@nixpkgs.nixlore.dev>
References: <541630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541630/commits/c0984aabedab91dd368f572dad3e7c6015abed3f
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactop/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index e54d58aec534..7b0a15ee20c7 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  llvmPackages,
   versionCheckHook,
   nix-update-script,
 }:
@@ -21,6 +22,14 @@ buildGoModule rec {
 
   proxyVendor = true;
 
+  nativeBuildInputs = [ llvmPackages.lld ];
+
+  env = {
+    # Work around ld64's libc++ hardening issue.
+    # TODO: Remove once #536365 reaches this branch.
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
   ldflags = [
     "-s"
     "-w"
