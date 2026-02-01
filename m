From: "bahrom04" <magdiyevbahrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] e-imzo: fix what until these port frees up to avoid port in use error
Date: Sun, 01 Feb 2026 07:40:37 +0000
Message-ID: <485860.patch.08a8779a59e4@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/08a8779a59e418f3d1918bf07267a3c5b0b8dadf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/e-imzo.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
index 346fd2986246..1755a2054255 100644
--- a/nixos/modules/services/security/e-imzo.nix
+++ b/nixos/modules/services/security/e-imzo.nix
@@ -38,6 +38,13 @@ in
         Type = "simple";
         Restart = "always";
         RestartSec = 1;
+        ExecStartPre = [
+          (pkgs.writeShellScript "e-imzo-check-port-availability" ''
+            until [ -z "$(${pkgs.iproute2}/bin/ss -tuln | grep -E ':(64646|64443)\>')" ]; do
+              sleep 1
+            done
+          '')
+        ];
         ExecStart = lib.getExe cfg.package;
 
         NoNewPrivileges = true;
