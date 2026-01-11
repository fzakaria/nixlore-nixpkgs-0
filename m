From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: fix battery thresholds
Date: Sun, 11 Jan 2026 10:37:07 +0000
Message-ID: <478982.patch.2a4910a7feed@nixpkgs.nixlore.dev>
In-Reply-To: <478982@nixpkgs.nixlore.dev>
References: <478982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478982/commits/2a4910a7feed8dd9aaa484e63bddb251eec7bf3c
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/auto-cpufreq.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/auto-cpufreq.nix b/nixos/modules/services/hardware/auto-cpufreq.nix
index e79d1542f252..7c88b63f604e 100644
--- a/nixos/modules/services/hardware/auto-cpufreq.nix
+++ b/nixos/modules/services/hardware/auto-cpufreq.nix
@@ -40,6 +40,8 @@ in
         path = with pkgs; [
           bash
           coreutils
+          # Battery thresholds control executes lsmod
+          kmod
         ];
 
         serviceConfig.WorkingDirectory = "";
