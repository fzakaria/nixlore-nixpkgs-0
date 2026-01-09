From: "bahrom04" <magdiyevbahrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] e-imzo: fix what until these port frees up to avoid port in use error
Date: Fri, 09 Jan 2026 13:35:47 +0000
Message-ID: <478414.patch.d63373619dfa@nixpkgs.nixlore.dev>
In-Reply-To: <478414@nixpkgs.nixlore.dev>
References: <478414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478414/commits/d63373619dfa96fe1bb7fe52706947173578e282
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/e-imzo.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
index d710cc9ac012..ed0fae3c7ad0 100644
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
