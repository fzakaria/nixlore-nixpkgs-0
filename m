From: "krecony" <55319736+krecony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/tpm2: activate PCR extension socket in initrd
Date: Fri, 30 Oct 2026 18:19:58 +0000
Message-ID: <581067.patch.e28258cedd5d@nixpkgs.nixlore.dev>
In-Reply-To: <581067@nixpkgs.nixlore.dev>
References: <581067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581067/commits/e28258cedd5d293801507cb1b9b3babdfe2cc791
X-GitHub-Login: krecony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initrd includes the PCR extension units but does not import their
upstream sockets.target.wants link. Systemd v262 introduced a change to
make systemd-cryptsetup and systemd-veritysetup depend on
systemd-pcrextend.socket being enabled during initrd.

Assisted-by: Codex GPT-6.1 <noreply@openai.com>
---
 nixos/modules/system/boot/systemd/tpm2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
index 9adbb885fffd..7a06e75b4de7 100644
--- a/nixos/modules/system/boot/systemd/tpm2.nix
+++ b/nixos/modules/system/boot/systemd/tpm2.nix
@@ -89,6 +89,8 @@
           "systemd-pcrextend@.service"
         ];
 
+        boot.initrd.systemd.sockets.systemd-pcrextend.wantedBy = [ "sockets.target" ];
+
         boot.initrd.availableKernelModules = [
           "tpm-tis"
         ]
