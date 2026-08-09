From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pnpmBuildHook: Add meta block
Date: Sun, 09 Aug 2026 19:06:43 +0000
Message-ID: <550875.patch.7edcdcf31ec2@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875/commits/7edcdcf31ec2de00cb7686a95ff0fc411daa135e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should've before so it's here now.
---
 pkgs/by-name/pn/pnpmBuildHook/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pn/pnpmBuildHook/package.nix b/pkgs/by-name/pn/pnpmBuildHook/package.nix
index 0c86980d53b8..c2fe5f1ae8c7 100644
--- a/pkgs/by-name/pn/pnpmBuildHook/package.nix
+++ b/pkgs/by-name/pn/pnpmBuildHook/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   makeSetupHook,
 }:
 makeSetupHook {
@@ -6,4 +7,8 @@ makeSetupHook {
   # the config hook must also be used.
   name = "pnpm-build-hook";
 
+  meta = {
+    maintainers = [ lib.maintainers.RossSmyth ];
+    license = lib.licenses.mit;
+  };
 } ./pnpm-build-hook.sh
