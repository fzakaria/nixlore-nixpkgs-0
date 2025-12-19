From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slurm: fix wrapper script
Date: Fri, 19 Dec 2025 05:39:00 +0000
Message-ID: <472284.patch.d16fefe6bc78@nixpkgs.nixlore.dev>
In-Reply-To: <472284@nixpkgs.nixlore.dev>
References: <472284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472284/commits/d16fefe6bc783c84e6fb2765fad942ebbaf7ff15
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/computing/slurm/slurm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 822e455ea50b..f66780b308c0 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -348,7 +348,7 @@ in
         then
           SLURM_CONF="${cfg.etcSlurm}/slurm.conf" "$EXE" "\$@"
         else
-          "$EXE" "\$0"
+          "$EXE" "\$@"
         fi
         EOT
           chmod +x "$wrappername"
