From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: mark with knownVulnerabilities and broken
Date: Tue, 13 Oct 2026 17:38:21 +0000
Message-ID: <573700.patch.3c47da412eb5@nixpkgs.nixlore.dev>
In-Reply-To: <573700@nixpkgs.nixlore.dev>
References: <573700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573700/commits/3c47da412eb5d2af36ddf28cbebf01dd35e15115
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users wanting to use a Git version should pull it from unstable.

Not-cherry-picked-because: it is properly up to date on unstable
---
 pkgs/tools/package-management/nix/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 3c4e8b9e450c..34a60c786411 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -241,7 +241,17 @@ lib.makeExtensible (
         }).appendPatches
           patches_common;
 
-      git = addTests "git" self.nixComponents_git.nix-everything;
+      git = addTests "git" (
+        self.nixComponents_git.nix-everything.overrideAttrs (old: {
+          meta = old.meta // {
+            broken = true;
+            knownVulnerabilities = [
+              "https://discourse.nixos.org/t/security-advisory-for-nix-and-lix-october-2026/80547"
+              "https://discourse.nixos.org/t/security-advisory-local-privilege-escalation-in-lix-and-nix/77407"
+            ];
+          };
+        })
+      );
 
       latest = self.nix_2_35;
 
