From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/tpm2: ensure `systemd-pcrextend.socket` is pulled in
Date: Mon, 02 Nov 2026 14:57:18 +0000
Message-ID: <582268.patch.cf9a0df70968@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268/commits/cf9a0df70968c196b0e6e153782319a479500f1b
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: omp/DeepSeek-V4.1-Flash-1017
---
 nixos/modules/system/boot/systemd/tpm2.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
index 9adbb885fffd..f50d77924882 100644
--- a/nixos/modules/system/boot/systemd/tpm2.nix
+++ b/nixos/modules/system/boot/systemd/tpm2.nix
@@ -60,6 +60,10 @@
         # NixOS.
         systemd.services."systemd-pcrlogin@".unitConfig.ConditionPathExists =
           "/run/systemd/nvpcr/login.auth";
+
+        systemd.sockets."systemd-pcrextend" = {
+          wantedBy = [ "sockets.target" ];
+        };
       }
     )
     (
@@ -101,6 +105,10 @@
           "${cfg.package}/lib/systemd/system-generators/systemd-tpm2-generator"
           "${cfg.package}/lib/systemd/systemd-pcrextend"
         ];
+
+        boot.initrd.systemd.sockets."systemd-pcrextend" = {
+          wantedBy = [ "sockets.target" ];
+        };
       }
     )
     (
