From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/journald: add systemd-journalctl varlink socket
Date: Wed, 18 Mar 2026 15:07:19 +0000
Message-ID: <501049.patch.30b1e384354c@nixpkgs.nixlore.dev>
In-Reply-To: <501049@nixpkgs.nixlore.dev>
References: <501049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049/commits/30b1e384354c95a8773cf759d26c70a1c31066f5
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New in systemd 260. Exposes io.systemd.JournalAccess at
/run/systemd/io.systemd.JournalAccess and registers it in
/run/varlink/registry/
---
 nixos/modules/system/boot/systemd/journald.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 279da8f47c0b..52b0bcf95b6b 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -130,6 +130,8 @@ in
       "systemd-journald-sync@.service"
       "systemd-journald-audit.socket"
       "systemd-journald-dev-log.socket"
+      "systemd-journalctl.socket"
+      "systemd-journalctl@.service"
       "syslog.socket"
     ];
 
