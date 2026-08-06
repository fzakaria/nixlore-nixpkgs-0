From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pipewire: extend config descriptions with restart needed
Date: Thu, 06 Aug 2026 00:17:59 +0000
Message-ID: <549706.patch.1af867944f35@nixpkgs.nixlore.dev>
In-Reply-To: <549706@nixpkgs.nixlore.dev>
References: <549706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549706/commits/1af867944f35cea38c8021ad022d819cedbc56e4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire/pipewire.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 468077987cd9..b7c070b6dcdb 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -208,6 +208,9 @@ in
 
             Every item in this attrset becomes a separate drop-in file in `/etc/pipewire/pipewire.conf.d`.
 
+            For changes to take effect, PipeWire service has to be restarted,
+            auto-restart can be enabled with `services.pipewire.restartOnConfigChange = true`.
+
             See `man pipewire.conf` for details, and [the PipeWire wiki][wiki] for examples.
 
             See also:
@@ -283,6 +286,9 @@ in
 
             Every item in this attrset becomes a separate drop-in file in `/etc/pipewire/pipewire-pulse.conf.d`.
 
+            For changes to take effect, PipeWire PulseAudio service has to be restarted,
+            auto-restart can be enabled with `services.pipewire.restartOnConfigChange = true`.
+
             See `man pipewire-pulse.conf` for details, and [the PipeWire wiki][wiki] for examples.
 
             See also:
@@ -327,6 +333,9 @@ in
 
           LV2/LADSPA dependencies will be picked up from config packages automatically
           via `passthru.requiredLv2Packages`/`passthru.requiredLadspaPackages`.
+
+          For changes to PipeWire or PipeWire PulseAudio to take effect, the corresponding service has to be restarted,
+          auto-restart can be enabled with `services.pipewire.restartOnConfigChange = true`.
         '';
       };
 
