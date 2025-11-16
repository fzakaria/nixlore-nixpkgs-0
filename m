From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] ceph: remove unused dependency from httpcore
Date: Sun, 16 Nov 2025 19:52:38 +0000
Message-ID: <462340.patch.ea34eac61bf8@nixpkgs.nixlore.dev>
In-Reply-To: <462340@nixpkgs.nixlore.dev>
References: <462340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462340/commits/ea34eac61bf8d9463b03d74bd9559f9f3d759972
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build of ceph and can be reverted once
https://github.com/NixOS/nixpkgs/pull/462435 reaches master.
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
 
