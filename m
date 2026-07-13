From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/speechd: add test for assertions and modules
Date: Mon, 13 Jul 2026 17:57:35 +0000
Message-ID: <541549.patch.6120dd3d2911@nixpkgs.nixlore.dev>
In-Reply-To: <541549@nixpkgs.nixlore.dev>
References: <541549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541549/commits/6120dd3d291146f40364392da7946b72d21da1d6
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 nixos/tests/all-tests.nix           |   4 +
 nixos/tests/speechd/assertions.nix  | 174 ++++++++++++++++++++++++++++
 nixos/tests/speechd/default.nix     |  56 +++++++++
 nixos/tests/speechd/module-test.nix | 124 ++++++++++++++++++++
 4 files changed, 358 insertions(+)
 create mode 100644 nixos/tests/speechd/assertions.nix
 create mode 100644 nixos/tests/speechd/default.nix
 create mode 100644 nixos/tests/speechd/module-test.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f321b6872c5a..2c719e133706 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1574,6 +1574,10 @@ in
   sonic-server = runTest ./sonic-server.nix;
   spacecookie = runTest ./spacecookie.nix;
   spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark { };
+  speechd = import ./speechd/default.nix {
+    inherit runTest;
+    inherit (pkgs) lib pkgs;
+  };
   speedtest-tracker = runTest ./speedtest-tracker.nix;
   spiped = runTest ./spiped.nix;
   spire = runTest ./spire.nix;
diff --git a/nixos/tests/speechd/assertions.nix b/nixos/tests/speechd/assertions.nix
new file mode 100644
index 000000000000..e701362c1a8c
--- /dev/null
+++ b/nixos/tests/speechd/assertions.nix
@@ -0,0 +1,174 @@
+{ lib, pkgs, ... }:
+
+let
+  evalSpeechd =
+    extraConfig:
+    (import ../../lib/eval-config.nix {
+      inherit lib;
+      system = pkgs.stdenv.hostPlatform.system;
+      modules = [
+        extraConfig
+        {
+          fileSystems."/" = {
+            device = "/dev/sda1";
+            fsType = "ext4";
+          };
+          boot.loader.grub.device = "/dev/sda";
+        }
+      ];
+    }).config;
+
+  hasFailingAssertion =
+    needle: cfg: lib.any (a: !a.assertion && lib.hasInfix needle a.message) cfg.assertions;
+
+  allAssertionsPass =
+    cfg:
+    let
+      failing = lib.filter (a: !a.assertion) cfg.assertions;
+    in
+    if failing == [ ] then
+      true
+    else
+      lib.trace (lib.concatMapStringsSep "\n" (a: "FAILED ASSERTION: ${a.message}") failing) false;
+
+in
+lib.runTests {
+
+  testCleanConfigHasNoAssertions = {
+    expr = allAssertionsPass (evalSpeechd {
+      services.speechd.enable = true;
+    });
+    expected = true;
+  };
+
+  testDefaultModuleValidNoAssertion = {
+    expr = allAssertionsPass (evalSpeechd {
+      services.speechd = {
+        enable = true;
+        modules.pico.enable = true;
+        defaultModule = "pico";
+      };
+    });
+    expected = true;
+  };
+
+  testModuleExtraModuleCollision = {
+    expr = hasFailingAssertion "is a predefined module in `services.speechd" (evalSpeechd {
+      services.speechd = {
+        enable = true;
+        extraModules.pico = "Debug 0";
+      };
+    });
+    expected = true;
+  };
+
+  testModuleExtraModuleCollisionEvenWhenEnabled = {
+    expr = hasFailingAssertion "is a predefined module in `services.speechd" (evalSpeechd {
+      services.speechd = {
+        enable = true;
+        modules.pico.enable = true;
+        extraModules.pico = "Debug 0";
+      };
+    });
+    expected = true;
+  };
+
+  testModuleExtraConfigAddModuleCollisionWithEnabledModule = {
+    expr =
+      hasFailingAssertion ''services.speechd.extraConfig contains an AddModule directive for "''
+        (evalSpeechd {
+          services.speechd = {
+            enable = true;
+            modules.espeakNg.enable = true;
+            extraConfig = ''
+              AddModule "espeakNg" "sd_espeak-ng" "espeak-ng.conf"
+            '';
+          };
+        });
+    expected = true;
+  };
+
+  testModuleExtraConfigAddModuleCollisionWithDisabledModule = {
+    expr =
+      hasFailingAssertion ''services.speechd.extraConfig contains an AddModule directive for "''
+        (evalSpeechd {
+          services.speechd = {
+            enable = true;
+            modules.pico.enable = false;
+            extraConfig = ''
+              AddModule "pico" "sd_pico"      "pico.conf"
+            '';
+          };
+        });
+    expected = true;
+  };
+
+  testModuleExtraConfigAddModuleCollisionWithDisabledModuleExtraWhiteSpace = {
+    expr =
+      hasFailingAssertion ''services.speechd.extraConfig contains an AddModule directive for "''
+        (evalSpeechd {
+          services.speechd = {
+            enable = true;
+            modules.pico.enable = false;
+            extraConfig = ''
+              AddModule                       "pico" "sd_pico"      "pico.conf"
+            '';
+          };
+        });
+    expected = true;
+  };
+
+  testModuleExtraConfigAddModuleCollisionWithExtraModule = {
+    expr =
+      hasFailingAssertion ''services.speechd.extraConfig contains an AddModule directive for "''
+        (evalSpeechd {
+          services.speechd = {
+            enable = true;
+            extraModules.myModules = ''Debug "1"'';
+            extraConfig = ''
+              AddModule "mymodules" "sd_generic"  "myModules.conf"
+            '';
+          };
+        });
+    expected = false;
+  };
+
+  testDefaultModuleUnknown = {
+    expr =
+      hasFailingAssertion
+        ''
+          but it
+          does not match the attribute name of an enabled module under
+          services.speechd.modules, nor a key in services.speechd.extraModules.
+        ''
+        (evalSpeechd {
+          services.speechd = {
+            enable = true;
+            defaultModule = "does-not-exist";
+          };
+        });
+    expected = true;
+  };
+
+  testUnrecognizedBackendName = {
+    expr =
+      hasFailingAssertion "services.speechd.modules contains unrecognized backend name(s):"
+        (evalSpeechd {
+          services.speechd = {
+            enable = true;
+            modules.doesNotExist.enable = true;
+          };
+        });
+    expected = true;
+  };
+
+  testExtraConfigLogLevelDirective = {
+    expr = hasFailingAssertion "services.speechd.extraConfig contains a" (evalSpeechd {
+      services.speechd = {
+        enable = true;
+        extraConfig = "LogLevel 5\n";
+      };
+    });
+    expected = true;
+  };
+}
diff --git a/nixos/tests/speechd/default.nix b/nixos/tests/speechd/default.nix
new file mode 100644
index 000000000000..eeef72bc5ba9
--- /dev/null
+++ b/nixos/tests/speechd/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  pkgs,
+  runTest,
+}:
+{
+
+  # Assertion Tests
+  assertions =
+    let
+      failures = import ./assertions.nix { inherit lib pkgs; };
+      checked = lib.debug.throwTestFailures { inherit failures; };
+    in
+    builtins.seq checked (pkgs.runCommand "speechd-assertions-test" { } "touch $out");
+
+  # Modules tests
+  # keep-sorted start block=yes case=no
+  espeakNg = runTest (
+    import ./module-test.nix {
+      inherit lib;
+      defaultModule = "espeakNg";
+      moduleConfig.debug = true;
+    }
+  );
+  # FIXME uncomment when MBROLA voices are fixed in eSpeak
+  # https://github.com/NixOS/nixpkgs/pull/541467
+  # espeakNgMbrola = runTest (
+  #   import ./module-test.nix {
+  #     inherit lib;
+  #     defaultModule = "espeakNg";
+  #     moduleConfig = {
+  #       debug = true;
+  #       mbrola = true;
+  #       mbrolaVoices = [
+  #         "us1"
+  #         "en1"
+  #       ];
+  #     };
+  #   }
+  # );
+  flite = runTest (
+    import ./module-test.nix {
+      inherit lib;
+      defaultModule = "flite";
+      moduleConfig.debug = true;
+    }
+  );
+  pico = runTest (
+    import ./module-test.nix {
+      inherit lib;
+      defaultModule = "pico";
+      moduleConfig.debug = true;
+    }
+  );
+  # keep-sorted end
+}
diff --git a/nixos/tests/speechd/module-test.nix b/nixos/tests/speechd/module-test.nix
new file mode 100644
index 000000000000..3197e1106801
--- /dev/null
+++ b/nixos/tests/speechd/module-test.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  defaultModule,
+  moduleConfig ? { },
+  otherModules ? { },
+  extraModulesConfig ? { },
+  extraConfigLines ? "",
+  extraChecks ? "",
+  audioOutputMethod ? [ "libao" ],
+  extraNodeConfig ? { },
+}:
+{
+  name = "speechd-${defaultModule}-${lib.concatStringsSep "-" audioOutputMethod}";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    lib.recursiveUpdate {
+      boot.kernelModules = [ "snd-aloop" ];
+
+      services.speechd = {
+        enable = true;
+        modules =
+          otherModules
+          // lib.optionalAttrs (moduleConfig != null) {
+            ${defaultModule} = {
+              enable = true;
+            }
+            // moduleConfig;
+          };
+        extraModules = extraModulesConfig;
+        defaultModule = defaultModule;
+        audioOutputMethod = audioOutputMethod;
+        logLevel = 5;
+        logDir = "/tmp/speech-debug";
+        extraConfig = extraConfigLines;
+      };
+
+      environment.systemPackages = [
+        pkgs.alsa-utils
+      ];
+
+      users.users.machine = {
+        isNormalUser = true;
+        linger = true;
+        password = "machine";
+      };
+    } extraNodeConfig;
+
+  testScript =
+    { nodes, ... }:
+    let
+      logDir = nodes.machine.services.speechd.logDir;
+    in
+    ''
+      import re
+
+      machine.start()
+      machine.wait_for_unit("multi-user.target")
+
+      machine.systemctl("reset-failed speech-dispatcher.service", "machine")
+      machine.systemctl("start speech-dispatcher.service", "machine")
+      machine.wait_for_unit("speech-dispatcher.service", "machine")
+
+      # --- Module test ---
+      machine.wait_until_succeeds(
+        "su - machine -c 'XDG_RUNTIME_DIR=/run/user/1000 spd-say -O | grep -q \"${defaultModule}\"'",
+        timeout=30,
+      )
+
+      # --- Log directory and Catch Start ---
+      machine.succeed("test -d ${logDir}")
+      machine.succeed("test -n \"$(ls ${logDir})\"")
+
+      # --- Sound Icons Test ---
+      machine.execute("arecord -D hw:Loopback,1,0 -f S16_LE -r 16000 -c 1 -d 5 /tmp/sound-icon-out.wav &")
+      machine.sleep(1)
+      status, out = machine.execute(
+        "su - machine -c 'XDG_RUNTIME_DIR=/run/user/1000 spd-say -I message' 2>&1"
+      )
+      print(f"sound_icon exit={status}\n{out}")
+      machine.sleep(2)
+      icon_size = int(machine.succeed("stat -c %s /tmp/sound-icon-out.wav").strip())
+      assert icon_size > 1_000, f"sound icon produced no audio: {icon_size} bytes"
+
+      # --- Audio output test ---
+      machine.execute("arecord -D hw:Loopback,1,0 -f S16_LE -r 16000 -c 1 -d 10 /tmp/spd-out.wav &")
+      machine.sleep(1)
+
+      machine.wait_until_succeeds("su - machine -c \"XDG_RUNTIME_DIR=/run/user/1000 spd-say -o ${defaultModule} -w 'Test a single sentence.'\"",
+        timeout=30,
+      )
+      machine.wait_until_succeeds("su - machine -c \"XDG_RUNTIME_DIR=/run/user/1000 spd-say -o ${defaultModule} -w 'Test from Speech Dispatcher via ${defaultModule}. Second sentence.'\"",
+        timeout=30,
+      )
+      machine.sleep(2)
+      spd_size = int(machine.succeed("stat -c %s /tmp/spd-out.wav").strip())
+      assert spd_size > 100_000, f"spd→${defaultModule} WAV too small, likely no audio: {spd_size} bytes"
+
+      # --- Rate / pitch / volume options ---
+      machine.succeed("su - machine -c \"XDG_RUNTIME_DIR=/run/user/1000 spd-say -o ${defaultModule} -r 50 -w 'Fast speech rate test.'\"")
+      machine.succeed("su - machine -c \"XDG_RUNTIME_DIR=/run/user/1000 spd-say -o ${defaultModule} -r -50 -w 'Slow speech rate test.'\"")
+      machine.succeed("su - machine -c \"XDG_RUNTIME_DIR=/run/user/1000 spd-say -o ${defaultModule} -p 50 -w 'High pitch test.'\"")
+      machine.succeed("su - machine -c \"XDG_RUNTIME_DIR=/run/user/1000 spd-say -o ${defaultModule} -i 50 -w 'High volume test.'\"")
+
+      # --- Log directory and content ---
+      machine.succeed("test -d ${logDir}")
+      machine.succeed("test -n \"$(ls ${logDir})\"")
+      machine.succeed("ls ${logDir}/${defaultModule}.log")
+
+      # --- No fatal errors in journal ---
+      journal = machine.succeed("su - machine -c 'journalctl --user --no-pager -o cat'")
+      pattern = re.compile(
+        r"Unknown Config-Option|Could not initialize engine|has no voice|"
+        r"Failed to set synthesis voice|Failed to set punctuation list|FATAL|core dumped",
+        re.IGNORECASE,
+      )
+      matches = [line for line in journal.splitlines() if pattern.search(line)]
+      if matches:
+        print("Found problem lines:\n" + "\n".join(matches))
+        raise AssertionError("Found error patterns in journal")
+
+      ${extraChecks}
+    '';
+}
