From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nfc-nci: Adjust pcscd system call hardening
Date: Thu, 09 Apr 2026 12:52:42 +0000
Message-ID: <508319.patch.d62b05d75b48@nixpkgs.nixlore.dev>
In-Reply-To: <508319@nixpkgs.nixlore.dev>
References: <508319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508319/commits/d62b05d75b4835711bab2f4fab3b4dc70b4bd08d
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/nfc-nci.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/hardware/nfc-nci.nix b/nixos/modules/hardware/nfc-nci.nix
index 34d69db2115c..21c2e859ad8d 100644
--- a/nixos/modules/hardware/nfc-nci.nix
+++ b/nixos/modules/hardware/nfc-nci.nix
@@ -185,6 +185,11 @@ in
       "nxp-pn5xx"
     ];
 
+    # libnfc-nci calls sched_setscheduler via pthread_setschedparam, which would be blocked by upstream SystemCallFilter=~@resources
+    systemd.services.pcscd.serviceConfig.SystemCallFilter = lib.mkIf cfg.enableIFD [
+      "sched_setscheduler"
+    ];
+
     services.pcscd.readerConfigs = lib.mkIf cfg.enableIFD [
       ''
         FRIENDLYNAME "NFC NCI"
