From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixosTests.syncthing*: handleTest -> runTest
Date: Sat, 20 Dec 2025 01:17:51 +0000
Message-ID: <472564.patch.545c90ff0f66@nixpkgs.nixlore.dev>
In-Reply-To: <472564@nixpkgs.nixlore.dev>
References: <472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472564/commits/545c90ff0f66a0757d5f30307bf6e55c0848cf48
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a partial backport of f34483be5ee2418a563545a56743b7b59c549935
from #410569 to the release-25.05 branch. Specifically, this is a
backport of only the Syncthing-related changes from that commit.

The main motivation behind this change is to make it easier to backport
some other commits that depend on changes from f34483be5ee2418a563545a56743b7b59c549935.
I’m backporting those other commits so that I can prevent
syncthing.tests.syncthing-many-devices from failing to build after
Syncthing is updated to version 1.29.7.

Co-authored-by: Jason Yundt <jason@jasonyundt.email>
---
 nixos/tests/all-tests.nix              |  10 +-
 nixos/tests/syncthing-init.nix         |  54 +++--
 nixos/tests/syncthing-many-devices.nix | 305 ++++++++++++-------------
 nixos/tests/syncthing-no-settings.nix  |  44 ++--
 nixos/tests/syncthing-relay.nix        |  48 ++--
 nixos/tests/syncthing.nix              | 120 +++++-----
 6 files changed, 286 insertions(+), 295 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 06b240297408..4e91e544be21 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1288,12 +1288,12 @@ in
   };
   sx = handleTest ./sx.nix { };
   sympa = handleTest ./sympa.nix { };
-  syncthing = handleTest ./syncthing.nix { };
+  syncthing = runTest ./syncthing.nix;
   syncthing-folders = runTest ./syncthing-folders.nix;
-  syncthing-init = handleTest ./syncthing-init.nix { };
-  syncthing-many-devices = handleTest ./syncthing-many-devices.nix { };
-  syncthing-no-settings = handleTest ./syncthing-no-settings.nix { };
-  syncthing-relay = handleTest ./syncthing-relay.nix { };
+  syncthing-init = runTest ./syncthing-init.nix;
+  syncthing-many-devices = runTest ./syncthing-many-devices.nix;
+  syncthing-no-settings = runTest ./syncthing-no-settings.nix;
+  syncthing-relay = runTest ./syncthing-relay.nix;
   sysfs = runTest ./sysfs.nix;
   sysinit-reactivation = runTest ./sysinit-reactivation.nix;
   systemd = handleTest ./systemd.nix { };
diff --git a/nixos/tests/syncthing-init.nix b/nixos/tests/syncthing-init.nix
index a4401805dcb2..8424b052f6fc 100644
--- a/nixos/tests/syncthing-init.nix
+++ b/nixos/tests/syncthing-init.nix
@@ -1,35 +1,33 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  let
+{ lib, pkgs, ... }:
+let
 
-    testId = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
+  testId = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
 
-  in
-  {
-    name = "syncthing-init";
-    meta.maintainers = with pkgs.lib.maintainers; [ lassulus ];
+in
+{
+  name = "syncthing-init";
+  meta.maintainers = with pkgs.lib.maintainers; [ lassulus ];
 
-    nodes.machine = {
-      services.syncthing = {
-        enable = true;
-        settings.devices.testDevice = {
-          id = testId;
-        };
-        settings.folders.testFolder = {
-          path = "/tmp/test";
-          devices = [ "testDevice" ];
-        };
-        settings.gui.user = "guiUser";
+  nodes.machine = {
+    services.syncthing = {
+      enable = true;
+      settings.devices.testDevice = {
+        id = testId;
       };
+      settings.folders.testFolder = {
+        path = "/tmp/test";
+        devices = [ "testDevice" ];
+      };
+      settings.gui.user = "guiUser";
     };
+  };
 
-    testScript = ''
-      machine.wait_for_unit("syncthing-init.service")
-      config = machine.succeed("cat /var/lib/syncthing/.config/syncthing/config.xml")
+  testScript = ''
+    machine.wait_for_unit("syncthing-init.service")
+    config = machine.succeed("cat /var/lib/syncthing/.config/syncthing/config.xml")
 
-      assert "testFolder" in config
-      assert "${testId}" in config
-      assert "guiUser" in config
-    '';
-  }
-)
+    assert "testFolder" in config
+    assert "${testId}" in config
+    assert "guiUser" in config
+  '';
+}
diff --git a/nixos/tests/syncthing-many-devices.nix b/nixos/tests/syncthing-many-devices.nix
index fc2fd3838e37..a00026faf299 100644
--- a/nixos/tests/syncthing-many-devices.nix
+++ b/nixos/tests/syncthing-many-devices.nix
@@ -1,166 +1,166 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
+{ lib, pkgs, ... }:
 
-  # This nixosTest is supposed to check the following:
-  #
-  # - Whether syncthing's API handles multiple requests for many devices, see
-  #   https://github.com/NixOS/nixpkgs/issues/260262
-  #
-  # - Whether syncthing-init.service generated bash script removes devices and
-  #   folders that are not present in the user's configuration, which is partly
-  #   injected into the script. See also:
-  #   https://github.com/NixOS/nixpkgs/issues/259256
-  #
+# This nixosTest is supposed to check the following:
+#
+# - Whether syncthing's API handles multiple requests for many devices, see
+#   https://github.com/NixOS/nixpkgs/issues/260262
+#
+# - Whether syncthing-init.service generated bash script removes devices and
+#   folders that are not present in the user's configuration, which is partly
+#   injected into the script. See also:
+#   https://github.com/NixOS/nixpkgs/issues/259256
+#
 
-  let
-    # Just a long path not to copy paste
-    configPath = "/var/lib/syncthing/.config/syncthing/config.xml";
+let
+  # Just a long path not to copy paste
+  configPath = "/var/lib/syncthing/.config/syncthing/config.xml";
 
-    # We will iterate this and more attribute sets defined here, later in the
-    # testScript. Start with this, and distinguish these settings from other
-    # settings, as we check these differently with xmllint, due to the ID.
-    settingsWithId = {
-      devices = {
-        # All of the device IDs used here were generated by the following command:
-        #
-        #    (${pkgs.syncthing}/bin/syncthing generate --home /tmp/foo\
-        #       | grep ID: | sed 's/.*ID: *//') && rm -rf /tmp/foo
-        #
-        # See also discussion at:
-        # https://forum.syncthing.net/t/how-to-generate-dummy-device-ids/20927/8
-        test_device1.id = "IVTZ5XF-EF3GKFT-GS4AZLG-IT6H2ZP-6WK75SF-AFXQXJJ-BNRZ4N6-XPDKVAU";
-        test_device2.id = "5C35H56-Z2GFF4F-F3IVD4B-GJYVWIE-SMDBJZN-GI66KWP-52JIQGN-4AVLYAM";
-        test_device3.id = "XKLSKHE-BZOHV7B-WQZACEF-GTH36NP-6JSBB6L-RXS3M7C-EEVWO2L-C5B4OAJ";
-        test_device4.id = "APN5Q7J-35GZETO-5KCLF35-ZA7KBWK-HGWPBNG-FERF24R-UTLGMEX-4VJ6PQX";
-        test_device5.id = "D4YXQEE-5MK6LIK-BRU5QWM-ZRXJCK2-N3RQBJE-23JKTQQ-LYGDPHF-RFPZIQX";
-        test_device6.id = "TKMCH64-T44VSLI-6FN2YLF-URBZOBR-ATO4DYX-GEDRIII-CSMRQAI-UAQMDQG";
-        test_device7.id = "472EEBG-Q4PZCD4-4CX6PGF-XS3FSQ2-UFXBZVB-PGNXWLX-7FKBLER-NJ3EMAR";
-        test_device8.id = "HW6KUMK-WTBG24L-2HZQXLO-TGJSG2M-2JG3FHX-5OGYRUJ-T6L5NN7-L364QAZ";
-        test_device9.id = "YAE24AP-7LSVY4T-J74ZSEM-A2IK6RB-FGA35TP-AG4CSLU-ED4UYYY-2J2TDQU";
-        test_device10.id = "277XFSB-OFMQOBI-3XGNGUE-Y7FWRV3-QQDADIY-QIIPQ26-EOGTYKW-JP2EXAI";
-        test_device11.id = "2WWXVTN-Q3QWAAY-XFORMRM-2FDI5XZ-OGN33BD-XOLL42R-DHLT2ML-QYXDQAU";
-      };
-      # Generates a few folders with IDs and paths as written...
-      folders = lib.pipe 6 [
-        (builtins.genList (x: {
-          name = "/var/lib/syncthing/test_folder${builtins.toString x}";
-          value = {
-            id = "DontDeleteMe${builtins.toString x}";
-          };
-        }))
-        builtins.listToAttrs
-      ];
+  # We will iterate this and more attribute sets defined here, later in the
+  # testScript. Start with this, and distinguish these settings from other
+  # settings, as we check these differently with xmllint, due to the ID.
+  settingsWithId = {
+    devices = {
+      # All of the device IDs used here were generated by the following command:
+      #
+      #    (${pkgs.syncthing}/bin/syncthing generate --home /tmp/foo\
+      #       | grep ID: | sed 's/.*ID: *//') && rm -rf /tmp/foo
+      #
+      # See also discussion at:
+      # https://forum.syncthing.net/t/how-to-generate-dummy-device-ids/20927/8
+      test_device1.id = "IVTZ5XF-EF3GKFT-GS4AZLG-IT6H2ZP-6WK75SF-AFXQXJJ-BNRZ4N6-XPDKVAU";
+      test_device2.id = "5C35H56-Z2GFF4F-F3IVD4B-GJYVWIE-SMDBJZN-GI66KWP-52JIQGN-4AVLYAM";
+      test_device3.id = "XKLSKHE-BZOHV7B-WQZACEF-GTH36NP-6JSBB6L-RXS3M7C-EEVWO2L-C5B4OAJ";
+      test_device4.id = "APN5Q7J-35GZETO-5KCLF35-ZA7KBWK-HGWPBNG-FERF24R-UTLGMEX-4VJ6PQX";
+      test_device5.id = "D4YXQEE-5MK6LIK-BRU5QWM-ZRXJCK2-N3RQBJE-23JKTQQ-LYGDPHF-RFPZIQX";
+      test_device6.id = "TKMCH64-T44VSLI-6FN2YLF-URBZOBR-ATO4DYX-GEDRIII-CSMRQAI-UAQMDQG";
+      test_device7.id = "472EEBG-Q4PZCD4-4CX6PGF-XS3FSQ2-UFXBZVB-PGNXWLX-7FKBLER-NJ3EMAR";
+      test_device8.id = "HW6KUMK-WTBG24L-2HZQXLO-TGJSG2M-2JG3FHX-5OGYRUJ-T6L5NN7-L364QAZ";
+      test_device9.id = "YAE24AP-7LSVY4T-J74ZSEM-A2IK6RB-FGA35TP-AG4CSLU-ED4UYYY-2J2TDQU";
+      test_device10.id = "277XFSB-OFMQOBI-3XGNGUE-Y7FWRV3-QQDADIY-QIIPQ26-EOGTYKW-JP2EXAI";
+      test_device11.id = "2WWXVTN-Q3QWAAY-XFORMRM-2FDI5XZ-OGN33BD-XOLL42R-DHLT2ML-QYXDQAU";
     };
-    # Non default options that we check later if were applied
-    settingsWithoutId = {
-      options = {
-        autoUpgradeIntervalH = 0;
-        urAccepted = -1;
-      };
-      gui = {
-        theme = "dark";
-      };
+    # Generates a few folders with IDs and paths as written...
+    folders = lib.pipe 6 [
+      (builtins.genList (x: {
+        name = "/var/lib/syncthing/test_folder${builtins.toString x}";
+        value = {
+          id = "DontDeleteMe${builtins.toString x}";
+        };
+      }))
+      builtins.listToAttrs
+    ];
+  };
+  # Non default options that we check later if were applied
+  settingsWithoutId = {
+    options = {
+      autoUpgradeIntervalH = 0;
+      urAccepted = -1;
     };
-    # Used later when checking whether settings were set in config.xml:
-    checkSettingWithId =
-      {
-        t, # t for type
-        id,
-        not ? false,
-      }:
-      ''
-        print("Searching for a ${t} with id ${id}")
-        configVal_${t} = machine.succeed(
-            "${pkgs.libxml2}/bin/xmllint "
-            "--xpath 'string(//${t}[@id=\"${id}\"]/@id)' ${configPath}"
-        )
-        print("${t}.id = {}".format(configVal_${t}))
-        assert "${id}" ${if not then "not" else ""} in configVal_${t}
-      '';
-    # Same as checkSettingWithId, but for 'options' and 'gui'
-    checkSettingWithoutId =
-      {
-        t, # t for type
-        n, # n for name
-        v, # v for value
-        not ? false,
-      }:
-      ''
-        print("checking whether setting ${t}.${n} is set to ${v}")
-        configVal_${t}_${n} = machine.succeed(
-            "${pkgs.libxml2}/bin/xmllint "
-            "--xpath 'string(/configuration/${t}/${n})' ${configPath}"
-        )
-        print("${t}.${n} = {}".format(configVal_${t}_${n}))
-        assert "${v}" ${if not then "not" else ""} in configVal_${t}_${n}
-      '';
-    # Removes duplication a bit to define this function for the IDs to delete -
-    # we check whether they were added after our script ran, and before the
-    # systemd unit's bash script ran, and afterwards - whether the systemd unit
-    # worked.
-    checkSettingsToDelete =
-      {
-        not,
-      }:
-      lib.pipe IDsToDelete [
-        (lib.mapAttrsToList (
-          t: id:
-          checkSettingWithId {
-            inherit t id;
-            inherit not;
-          }
-        ))
-        lib.concatStrings
-      ];
-    # These IDs are added to syncthing using the API, similarly to how the
-    # generated systemd unit's bash script does it. Only we add it and expect the
-    # systemd unit bash script to remove them when executed.
-    IDsToDelete = {
-      # Also created using the syncthing generate command above
-      device = "LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK";
-      # Intentionally this is a substring of the IDs of the 'test_folder's, as
-      # explained in: https://github.com/NixOS/nixpkgs/issues/259256
-      folder = "DeleteMe";
+    gui = {
+      theme = "dark";
     };
-    addDeviceToDeleteScript = pkgs.writers.writeBash "syncthing-add-device-to-delete.sh" ''
-      set -euo pipefail
+  };
+  # Used later when checking whether settings were set in config.xml:
+  checkSettingWithId =
+    {
+      t, # t for type
+      id,
+      not ? false,
+    }:
+    ''
+      print("Searching for a ${t} with id ${id}")
+      configVal_${t} = machine.succeed(
+          "${pkgs.libxml2}/bin/xmllint "
+          "--xpath 'string(//${t}[@id=\"${id}\"]/@id)' ${configPath}"
+      )
+      print("${t}.id = {}".format(configVal_${t}))
+      assert "${id}" ${if not then "not" else ""} in configVal_${t}
+    '';
+  # Same as checkSettingWithId, but for 'options' and 'gui'
+  checkSettingWithoutId =
+    {
+      t, # t for type
+      n, # n for name
+      v, # v for value
+      not ? false,
+    }:
+    ''
+      print("checking whether setting ${t}.${n} is set to ${v}")
+      configVal_${t}_${n} = machine.succeed(
+          "${pkgs.libxml2}/bin/xmllint "
+          "--xpath 'string(/configuration/${t}/${n})' ${configPath}"
+      )
+      print("${t}.${n} = {}".format(configVal_${t}_${n}))
+      assert "${v}" ${if not then "not" else ""} in configVal_${t}_${n}
+    '';
+  # Removes duplication a bit to define this function for the IDs to delete -
+  # we check whether they were added after our script ran, and before the
+  # systemd unit's bash script ran, and afterwards - whether the systemd unit
+  # worked.
+  checkSettingsToDelete =
+    {
+      not,
+    }:
+    lib.pipe IDsToDelete [
+      (lib.mapAttrsToList (
+        t: id:
+        checkSettingWithId {
+          inherit t id;
+          inherit not;
+        }
+      ))
+      lib.concatStrings
+    ];
+  # These IDs are added to syncthing using the API, similarly to how the
+  # generated systemd unit's bash script does it. Only we add it and expect the
+  # systemd unit bash script to remove them when executed.
+  IDsToDelete = {
+    # Also created using the syncthing generate command above
+    device = "LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK";
+    # Intentionally this is a substring of the IDs of the 'test_folder's, as
+    # explained in: https://github.com/NixOS/nixpkgs/issues/259256
+    folder = "DeleteMe";
+  };
+  addDeviceToDeleteScript = pkgs.writers.writeBash "syncthing-add-device-to-delete.sh" ''
+    set -euo pipefail
 
-      export RUNTIME_DIRECTORY=/tmp
+    export RUNTIME_DIRECTORY=/tmp
 
-      curl() {
-          # get the api key by parsing the config.xml
-          while
-              ! ${pkgs.libxml2}/bin/xmllint \
-                  --xpath 'string(configuration/gui/apikey)' \
-                  ${configPath} \
-                  >"$RUNTIME_DIRECTORY/api_key"
-          do sleep 1; done
+    curl() {
+        # get the api key by parsing the config.xml
+        while
+            ! ${pkgs.libxml2}/bin/xmllint \
+                --xpath 'string(configuration/gui/apikey)' \
+                ${configPath} \
+                >"$RUNTIME_DIRECTORY/api_key"
+        do sleep 1; done
 
-          (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
+        (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
 
-          ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
-              --retry 1000 --retry-delay 1 --retry-all-errors \
-              "$@"
-      }
-      curl -d ${lib.escapeShellArg (builtins.toJSON { deviceID = IDsToDelete.device; })} \
-          -X POST 127.0.0.1:8384/rest/config/devices
-      curl -d ${lib.escapeShellArg (builtins.toJSON { id = IDsToDelete.folder; })} \
-          -X POST 127.0.0.1:8384/rest/config/folders
-    '';
-  in
-  {
-    name = "syncthing-many-devices";
-    meta.maintainers = with lib.maintainers; [ doronbehar ];
+        ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
+            --retry 1000 --retry-delay 1 --retry-all-errors \
+            "$@"
+    }
+    curl -d ${lib.escapeShellArg (builtins.toJSON { deviceID = IDsToDelete.device; })} \
+        -X POST 127.0.0.1:8384/rest/config/devices
+    curl -d ${lib.escapeShellArg (builtins.toJSON { id = IDsToDelete.folder; })} \
+        -X POST 127.0.0.1:8384/rest/config/folders
+  '';
+in
+{
+  name = "syncthing-many-devices";
+  meta.maintainers = with lib.maintainers; [ doronbehar ];
 
-    nodes.machine = {
-      services.syncthing = {
-        enable = true;
-        overrideDevices = true;
-        overrideFolders = true;
-        settings = settingsWithoutId // settingsWithId;
-      };
+  nodes.machine = {
+    services.syncthing = {
+      enable = true;
+      overrideDevices = true;
+      overrideFolders = true;
+      settings = settingsWithoutId // settingsWithId;
     };
-    testScript = ''
+  };
+  testScript =
+    ''
       machine.wait_for_unit("syncthing-init.service")
     ''
     + (lib.pipe settingsWithId [
@@ -220,5 +220,4 @@ import ./make-test-python.nix (
       ).strip() # strip from new lines
       machine.copy_from_vm(mergeScript, "")
     '';
-  }
-)
+}
diff --git a/nixos/tests/syncthing-no-settings.nix b/nixos/tests/syncthing-no-settings.nix
index 904f3eb37356..ee79d389e92a 100644
--- a/nixos/tests/syncthing-no-settings.nix
+++ b/nixos/tests/syncthing-no-settings.nix
@@ -1,26 +1,24 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "syncthing";
-    meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
+{ lib, pkgs, ... }:
+{
+  name = "syncthing";
+  meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
 
-    nodes = {
-      a = {
-        environment.systemPackages = with pkgs; [
-          curl
-          libxml2
-          syncthing
-        ];
-        services.syncthing = {
-          enable = true;
-        };
+  nodes = {
+    a = {
+      environment.systemPackages = with pkgs; [
+        curl
+        libxml2
+        syncthing
+      ];
+      services.syncthing = {
+        enable = true;
       };
     };
-    # Test that indeed a syncthing-init.service systemd service is not created.
-    #
-    testScript = # python
-      ''
-        a.succeed("systemctl list-unit-files | awk '$1 == \"syncthing-init.service\" {exit 1;}'")
-      '';
-  }
-)
+  };
+  # Test that indeed a syncthing-init.service systemd service is not created.
+  #
+  testScript = # python
+    ''
+      a.succeed("systemctl list-unit-files | awk '$1 == \"syncthing-init.service\" {exit 1;}'")
+    '';
+}
diff --git a/nixos/tests/syncthing-relay.nix b/nixos/tests/syncthing-relay.nix
index b11e37b1acec..29793363414e 100644
--- a/nixos/tests/syncthing-relay.nix
+++ b/nixos/tests/syncthing-relay.nix
@@ -1,29 +1,27 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "syncthing-relay";
-    meta.maintainers = [ ];
+{ lib, pkgs, ... }:
+{
+  name = "syncthing-relay";
+  meta.maintainers = with pkgs.lib.maintainers; [ ];
 
-    nodes.machine = {
-      environment.systemPackages = [ pkgs.jq ];
-      services.syncthing.relay = {
-        enable = true;
-        providedBy = "nixos-test";
-        pools = [ ]; # Don't connect to any pool while testing.
-        port = 12345;
-        statusPort = 12346;
-      };
+  nodes.machine = {
+    environment.systemPackages = [ pkgs.jq ];
+    services.syncthing.relay = {
+      enable = true;
+      providedBy = "nixos-test";
+      pools = [ ]; # Don't connect to any pool while testing.
+      port = 12345;
+      statusPort = 12346;
     };
+  };
 
-    testScript = ''
-      machine.wait_for_unit("syncthing-relay.service")
-      machine.wait_for_open_port(12345)
-      machine.wait_for_open_port(12346)
+  testScript = ''
+    machine.wait_for_unit("syncthing-relay.service")
+    machine.wait_for_open_port(12345)
+    machine.wait_for_open_port(12346)
 
-      out = machine.succeed(
-          "curl -sSf http://localhost:12346/status | jq -r '.options.\"provided-by\"'"
-      )
-      assert "nixos-test" in out
-    '';
-  }
-)
+    out = machine.succeed(
+        "curl -sSf http://localhost:12346/status | jq -r '.options.\"provided-by\"'"
+    )
+    assert "nixos-test" in out
+  '';
+}
diff --git a/nixos/tests/syncthing.nix b/nixos/tests/syncthing.nix
index f3e2614a0b83..6ba21fb89fc2 100644
--- a/nixos/tests/syncthing.nix
+++ b/nixos/tests/syncthing.nix
@@ -1,72 +1,70 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "syncthing";
-    meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
+{ lib, pkgs, ... }:
+{
+  name = "syncthing";
+  meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
 
-    nodes = rec {
-      a = {
-        environment.systemPackages = with pkgs; [
-          curl
-          libxml2
-          syncthing
-        ];
-        services.syncthing = {
-          enable = true;
-          openDefaultPorts = true;
-        };
+  nodes = rec {
+    a = {
+      environment.systemPackages = with pkgs; [
+        curl
+        libxml2
+        syncthing
+      ];
+      services.syncthing = {
+        enable = true;
+        openDefaultPorts = true;
       };
-      b = a;
     };
+    b = a;
+  };
 
-    testScript = ''
-      import json
-      import shlex
+  testScript = ''
+    import json
+    import shlex
 
-      confdir = "/var/lib/syncthing/.config/syncthing"
+    confdir = "/var/lib/syncthing/.config/syncthing"
 
 
-      def addPeer(host, name, deviceID):
-          APIKey = host.succeed(
-              "xmllint --xpath 'string(configuration/gui/apikey)' %s/config.xml" % confdir
-          ).strip()
-          oldConf = host.succeed(
-              "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config" % APIKey
-          )
-          conf = json.loads(oldConf)
-          conf["devices"].append({"deviceID": deviceID, "id": name})
-          conf["folders"].append(
-              {
-                  "devices": [{"deviceID": deviceID}],
-                  "id": "foo",
-                  "path": "/var/lib/syncthing/foo",
-                  "rescanIntervalS": 1,
-              }
-          )
-          newConf = json.dumps(conf)
-          host.succeed(
-              "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config -X PUT -d %s"
-              % (APIKey, shlex.quote(newConf))
-          )
+    def addPeer(host, name, deviceID):
+        APIKey = host.succeed(
+            "xmllint --xpath 'string(configuration/gui/apikey)' %s/config.xml" % confdir
+        ).strip()
+        oldConf = host.succeed(
+            "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config" % APIKey
+        )
+        conf = json.loads(oldConf)
+        conf["devices"].append({"deviceID": deviceID, "id": name})
+        conf["folders"].append(
+            {
+                "devices": [{"deviceID": deviceID}],
+                "id": "foo",
+                "path": "/var/lib/syncthing/foo",
+                "rescanIntervalS": 1,
+            }
+        )
+        newConf = json.dumps(conf)
+        host.succeed(
+            "curl -Ssf -H 'X-API-Key: %s' 127.0.0.1:8384/rest/config -X PUT -d %s"
+            % (APIKey, shlex.quote(newConf))
+        )
 
 
-      start_all()
-      a.wait_for_unit("syncthing.service")
-      b.wait_for_unit("syncthing.service")
-      a.wait_for_open_port(22000)
-      b.wait_for_open_port(22000)
+    start_all()
+    a.wait_for_unit("syncthing.service")
+    b.wait_for_unit("syncthing.service")
+    a.wait_for_open_port(22000)
+    b.wait_for_open_port(22000)
 
-      aDeviceID = a.succeed("syncthing -home=%s -device-id" % confdir).strip()
-      bDeviceID = b.succeed("syncthing -home=%s -device-id" % confdir).strip()
-      addPeer(a, "b", bDeviceID)
-      addPeer(b, "a", aDeviceID)
+    aDeviceID = a.succeed("syncthing -home=%s -device-id" % confdir).strip()
+    bDeviceID = b.succeed("syncthing -home=%s -device-id" % confdir).strip()
+    addPeer(a, "b", bDeviceID)
+    addPeer(b, "a", aDeviceID)
 
-      a.wait_for_file("/var/lib/syncthing/foo")
-      b.wait_for_file("/var/lib/syncthing/foo")
-      a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
-      b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
-      a.wait_for_file("/var/lib/syncthing/foo/b2a")
-      b.wait_for_file("/var/lib/syncthing/foo/a2b")
-    '';
-  }
-)
+    a.wait_for_file("/var/lib/syncthing/foo")
+    b.wait_for_file("/var/lib/syncthing/foo")
+    a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
+    b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
+    a.wait_for_file("/var/lib/syncthing/foo/b2a")
+    b.wait_for_file("/var/lib/syncthing/foo/a2b")
+  '';
+}
