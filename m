From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ceph: remove unused dependency from httpcore"
Date: Sun, 30 Nov 2025 00:32:01 +0000
Message-ID: <466427.patch.4d74eb6ca007@nixpkgs.nixlore.dev>
In-Reply-To: <466427@nixpkgs.nixlore.dev>
References: <466427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466427/commits/4d74eb6ca007f5bc8d35c176eba6758ab98eff35
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ea34eac61bf8d9463b03d74bd9559f9f3d759972 because the
dependency was removed from python3Packages.httpcore.
---
 pkgs/by-name/ce/ceph/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index 64ee3416ed82..e2b1d67d4759 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -321,9 +321,6 @@ let
           };
         });
 
-        httpcore = super.httpcore.overridePythonAttrs (old: {
-          nativeCheckInputs = lib.remove self.pproxy old.nativeCheckInputs;
-        });
       };
   };
 
