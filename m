From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] nixos/tests/firefox: record audio with PulseAudio
Date: Fri, 17 Jul 2026 22:48:48 +0000
Message-ID: <543078.patch.a4e04f1a3838@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/a4e04f1a3838427b945440bbc1b87ff644e71848
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ALSA recorder is backed by the snd_aloop kernel module. ALSA devices
are not namespaced, so making this device available to nspawn would
require loading it in the shared host kernel and passing its host-global
/dev/snd nodes into the container.

https://man7.org/linux/man-pages/man7/namespaces.7.html

Use a system-wide PulseAudio null sink and capture its monitor source.
This keeps audio generation and capture in user space and uses the same
path independently of the test driver.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/tests/firefox.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 2eee50f3396a..0e99767ca80b 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -23,15 +23,35 @@
         package = firefoxPackage;
       };
 
-      hardware.alsa = {
+      services.pipewire = {
+        enable = false;
+        alsa.enable = false;
+        pulse.enable = false;
+      };
+
+      services.pulseaudio = {
         enable = true;
-        enableRecorder = true;
-        defaultDevice.playback = "pcm.recorder";
+        systemWide = true;
+        extraConfig = ''
+          load-module module-null-sink sink_name=recorder
+          set-default-sink recorder
+        '';
       };
 
+      users.users.root.extraGroups = [ "pulse-access" ];
+
+      systemd.services.pulseaudio.wantedBy = [ "multi-user.target" ];
+
       systemd.services.audio-recorder = {
         description = "Record NixOS test audio to /tmp/record.wav";
-        script = "${pkgs.alsa-utils}/bin/arecord -Drecorder -fS16_LE -r48000 -c2 /tmp/record.wav";
+        after = [ "pulseaudio.service" ];
+        requires = [ "pulseaudio.service" ];
+        script = ''
+          ${pkgs.pulseaudio}/bin/parec \
+            --device=recorder.monitor \
+            --file-format=wav \
+            /tmp/record.wav
+        '';
       };
 
     };
