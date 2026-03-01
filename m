From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sing-box: wait until network is up
Date: Sun, 01 Mar 2026 04:39:46 +0000
Message-ID: <495426.patch.3f8046585b7b@nixpkgs.nixlore.dev>
In-Reply-To: <495426@nixpkgs.nixlore.dev>
References: <495426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495426/commits/3f8046585b7bcabe6214313bf7f029a427f8ab95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 716ce143d9ccaa34437f7ad9c8cd774f2db24e1c)
---
 nixos/modules/services/networking/sing-box.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
index 866c9f4fe470..bdf5c93ea1ee 100644
--- a/nixos/modules/services/networking/sing-box.nix
+++ b/nixos/modules/services/networking/sing-box.nix
@@ -89,6 +89,8 @@ in
           "${lib.getExe cfg.package} -D \${STATE_DIRECTORY} -C \${RUNTIME_DIRECTORY} run"
         ];
       };
+      # After= is specified by upstream
+      requires = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
     };
 
