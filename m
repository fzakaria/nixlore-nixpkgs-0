From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] speechd: add festival interoperability test
Date: Sat, 27 Jun 2026 18:36:03 +0000
Message-ID: <536089.patch.5a47127d72f9@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/5a47127d72f91189488860f1aca308576f3edfab
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speechd can use services.festival as a speech server.

Assisted-by: Claude Sonnet 4.6 Low
---
 doc/release-notes/rl-2611.section.md |  5 +-
 nixos/tests/all-tests.nix            |  3 ++
 nixos/tests/speechd/default.nix      |  6 +++
 nixos/tests/speechd/festival.nix     | 72 ++++++++++++++++++++++++++++
 4 files changed, 85 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/speechd/default.nix
 create mode 100644 nixos/tests/speechd/festival.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ee5193c16bd0..24267d3bd3ad 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -172,4 +172,7 @@
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
 
-- Create the first release note entry in this section!
+- Festival is now available as a text to speech engine.
+  It can be configured in `programs.festival` with many different voices available.
+  For use with Speech-dispatcher, Festival can be run as a server with `services.festival`.
+  `services.festival` inherits voices and configurations from `programs.festival`.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c3a046b26b8..88abcfd26562 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1588,6 +1588,9 @@ in
   sonic-server = runTest ./sonic-server.nix;
   spacecookie = runTest ./spacecookie.nix;
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark { };
+  speechd = import ./speechd/default.nix {
+    inherit runTest;
+  };
   speedtest-tracker = runTest ./speedtest-tracker.nix;
   spiped = runTest ./spiped.nix;
   spire = runTest ./spire.nix;
diff --git a/nixos/tests/speechd/default.nix b/nixos/tests/speechd/default.nix
new file mode 100644
index 000000000000..226ca1f4fb26
--- /dev/null
+++ b/nixos/tests/speechd/default.nix
@@ -0,0 +1,6 @@
+{
+  runTest,
+}:
+{
+  festival = runTest ./festival.nix;
+}
diff --git a/nixos/tests/speechd/festival.nix b/nixos/tests/speechd/festival.nix
new file mode 100644
index 000000000000..e9e09087d1d4
--- /dev/null
+++ b/nixos/tests/speechd/festival.nix
@@ -0,0 +1,72 @@
+{
+  pkgs,
+  self,
+  lib,
+  ...
+}:
+
+{
+  name = "speechd-festival";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      boot.kernelModules = [ "snd-aloop" ];
+
+      programs.festival = {
+        enable = true;
+        defaultVoice = v: v.kal_diphone;
+        extraVoices = voices: with voices; [ kal_diphone ];
+        speechdSupport = true;
+      };
+
+      services.festival.enable = true;
+      services.speechd.enable = true;
+
+      environment.systemPackages = [ pkgs.alsa-utils ];
+
+      users.users.machine = {
+        isNormalUser = true;
+        linger = true;
+        password = "machine";
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    # Dump user journal to help debug if festival fails to start
+    machine.succeed("su - machine -c 'journalctl --user -xeu festival.service --no-pager' || true")
+
+    machine.systemctl("reset-failed festival.service", "machine")
+    machine.systemctl("start festival.service", "machine")
+    machine.wait_for_unit("festival.service", "machine")
+
+    machine.systemctl("start speech-dispatcher.service", "machine")
+    machine.wait_for_unit("speech-dispatcher.service", "machine")
+
+    # Direct Festival test
+    machine.succeed(
+      "echo '(utt.save.wave (utt.synth (Utterance Text \"Festival test. Festival test.\")) \"/tmp/tts-out.wav\" (quote riff))' | festival --pipe"
+    )
+    size = int(machine.succeed("stat -c %s /tmp/tts-out.wav").strip())
+    assert size > 44, f"Festival WAV too small: {size} bytes"
+
+    # spd-say test: record the loopback while spd-say speaks
+    machine.execute("arecord -D hw:Loopback,1,0 -f S16_LE -r 16000 -c 1 -d 10 /tmp/spd-out.wav &")
+    machine.sleep(1)
+
+    machine.succeed("spd-say -o festival -w 'Test from Speech Dispatcher via Festival. Second sentence.'")
+
+    machine.sleep(2)
+
+    spd_size = int(machine.succeed("stat -c %s /tmp/spd-out.wav").strip())
+    assert spd_size > 100_000, f"spd→festival WAV too small, likely no audio: {spd_size} bytes"
+
+    machine.fail(
+      "su - machine -c 'journalctl --user --no-pager -o cat'"
+      " | grep -qE 'command not found|Cannot load wavefile|SIOD ERROR'"
+    )
+  '';
+}
