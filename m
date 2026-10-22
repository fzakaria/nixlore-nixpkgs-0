From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-lfs-transfer: add passthru.updateScript
Date: Thu, 22 Oct 2026 09:57:43 +0000
Message-ID: <577265.patch.0575e42d07e4@nixpkgs.nixlore.dev>
In-Reply-To: <577265@nixpkgs.nixlore.dev>
References: <577265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577265/commits/0575e42d07e4a76d9bf256a3567dd7015ceb0810
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-lfs-transfer/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
index 576a2b81f459..b7966fb75833 100644
--- a/pkgs/by-name/gi/git-lfs-transfer/package.nix
+++ b/pkgs/by-name/gi/git-lfs-transfer/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildGoModule {
   pname = "git-lfs-transfer";
@@ -16,6 +17,15 @@ buildGoModule {
 
   vendorHash = "sha256-1cGlhLdnU6yTqzcB3J1cq3gawncbtdgkb3LFh2ZmXbM=";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9.]*(?:-unstable-[0-9-]*))"
+      "--version"
+      "branch"
+    ];
+  };
+
   meta = {
     description = "Server-side implementation of the Git LFS pure-SSH protocol";
     mainProgram = "git-lfs-transfer";
