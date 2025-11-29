From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: remove unused dependency from httpcore
Date: Sat, 29 Nov 2025 20:16:42 +0000
Message-ID: <466357.patch.71a319027352@nixpkgs.nixlore.dev>
In-Reply-To: <466357@nixpkgs.nixlore.dev>
References: <466357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466357/commits/71a31902735211f53e939799c348f9f3991daf51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build of ceph and can be reverted once
https://github.com/NixOS/nixpkgs/pull/462435 reaches master.

(cherry picked from commit ea34eac61bf8d9463b03d74bd9559f9f3d759972)
---
 pkgs/by-name/ce/ceph/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index e2b1d67d4759..64ee3416ed82 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -321,6 +321,9 @@ let
           };
         });
 
+        httpcore = super.httpcore.overridePythonAttrs (old: {
+          nativeCheckInputs = lib.remove self.pproxy old.nativeCheckInputs;
+        });
       };
   };
 
