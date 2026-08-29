From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests: test tpm2-totp CLI usage & Plymouth integration
Date: Sat, 29 Aug 2026 13:57:21 +0000
Message-ID: <557700.patch.fa127cfccc5c@nixpkgs.nixlore.dev>
In-Reply-To: <557700@nixpkgs.nixlore.dev>
References: <557700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557700/commits/fa127cfccc5c7692691ee70d1aa524ef912a7964
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |   1 +
 nixos/tests/tpm2-totp/_common.nix  |  89 ++++++++++++++++++++++++
 nixos/tests/tpm2-totp/cli.nix      | 106 +++++++++++++++++++++++++++++
 nixos/tests/tpm2-totp/default.nix  |   5 ++
 nixos/tests/tpm2-totp/plymouth.nix |  76 +++++++++++++++++++++
 5 files changed, 277 insertions(+)
 create mode 100644 nixos/tests/tpm2-totp/_common.nix
 create mode 100644 nixos/tests/tpm2-totp/cli.nix
 create mode 100644 nixos/tests/tpm2-totp/default.nix
 create mode 100644 nixos/tests/tpm2-totp/plymouth.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index eb56b7796a98..e84fb153d39b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1818,6 +1818,7 @@ in
   tor = runTest ./tor.nix;
   tpm-ek = handleTest ./tpm-ek { };
   tpm2 = import ./tpm2 { inherit runTest; };
+  tpm2-totp = import ./tpm2-totp { inherit runTest; };
   traccar = runTest ./traccar.nix;
   # tracee requires bpf
   tracee = handleTestOn [ "x86_64-linux" ] ./tracee.nix { };
diff --git a/nixos/tests/tpm2-totp/_common.nix b/nixos/tests/tpm2-totp/_common.nix
new file mode 100644
index 000000000000..b07f8e9ff38f
--- /dev/null
+++ b/nixos/tests/tpm2-totp/_common.nix
@@ -0,0 +1,89 @@
+# common test properties shared across the tpm2-totp tests
+{
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (builtins) concatStringsSep;
+  inherit (lib) types;
+  inherit (lib.options) mkOption;
+  inherit (lib.strings) escapeShellArgs;
+
+  cfg = config.test-tpm2-totp;
+in
+{
+
+  _class = "nixosTest";
+
+  # for shared test properties
+  # (makes it easier to reuse tests externally with different PCRs)
+  options.test-tpm2-totp = {
+
+    banks = mkOption {
+      type = with types; listOf str;
+      default = [
+        "SHA1"
+        "SHA256"
+      ];
+      description = "PCR banks to seal secret of tpm2-totp against";
+    };
+
+    bankToHexLength = mkOption {
+      type = with types; attrsOf int;
+      default = {
+        SHA1 = 40;
+        SHA256 = 64;
+      };
+      description = "Length of hex-encoded PCR value for each supported bank";
+    };
+
+    sealArgs = mkOption {
+      type = types.str;
+      internal = true;
+      readOnly = true;
+      default = escapeShellArgs [
+        "--banks"
+        (concatStringsSep "," cfg.banks)
+        "--pcrs"
+        (concatStringsSep "," cfg.pcrs)
+      ];
+      description = "Arguments for tpm2-totp when generating a secret";
+    };
+
+    pcrs = mkOption {
+      type = with types; listOf str;
+      default = [
+        "0"
+        "1"
+        "2"
+        "3"
+        "4"
+        "5"
+        "6"
+      ];
+      description = "PCRs to seal secret of tpm2-totp against";
+    };
+
+  };
+
+  config = {
+
+    # tests are similar enough to share maintainers
+    meta.maintainers = with lib.maintainers; [
+      Zocker1999NET
+    ];
+
+    nodes.machine.virtualisation = {
+
+      # obviously required
+      tpm.enable = true;
+
+      # interestingly not actually required for tests to pass
+      # but is a more realistic setup than legacy boot
+      useEFIBoot = true;
+
+    };
+
+  };
+}
diff --git a/nixos/tests/tpm2-totp/cli.nix b/nixos/tests/tpm2-totp/cli.nix
new file mode 100644
index 000000000000..753fa45ba583
--- /dev/null
+++ b/nixos/tests/tpm2-totp/cli.nix
@@ -0,0 +1,106 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (builtins) head;
+  inherit (lib.strings)
+    escapeShellArgs
+    replicate
+    toLower
+    ;
+
+  cfg = config.test-tpm2-totp;
+
+  # extend a used PCR to invalidate the TOTP
+  pcrExtendCmd =
+    let
+      bank = head cfg.banks;
+      pcr = head cfg.pcrs;
+      bankLength = cfg.bankToHexLength.${bank};
+    in
+    escapeShellArgs [
+      "tpm2_pcrextend"
+      "${pcr}:${toLower bank}=${replicate bankLength "0"}"
+    ];
+
+  totpPassword = "-P abcdef";
+  totpInvalidPassword = "-P wrong";
+in
+{
+
+  _class = "nixosTest";
+
+  imports = [
+    ./_common.nix
+  ];
+
+  name = "tpm2-totp-cli";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = with pkgs; [
+        tpm2-tools # for tpm2_pcrextend
+        tpm2-totp # manually test the CLI commands (without using module)
+        oath-toolkit # for oathtool, to independently verify the TOTP
+      ];
+    };
+
+  testScript = ''
+    import re
+
+    def extract_secret(out: str) -> str:
+      """extract TOTP secret from tpm2-totp output"""
+      url = next(l for l in out.splitlines() if l.startswith("otpauth://"))
+      return url.split("secret=")[1]
+
+    # wait for systemd finished booting, otherwise PCRs might still change
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("calculate fails when no secret is stored"):
+      machine.fail("tpm2-totp calculate")
+
+    with subtest("typical tpm2-totp setup flow"):
+      out = machine.succeed("tpm2-totp ${totpPassword} ${cfg.sealArgs} generate")
+      secret = extract_secret(out)
+      print(f"secret: {secret!r}")
+
+    with subtest("calculate produces a TOTP that matches oathtool"):
+      totp = machine.succeed("tpm2-totp calculate").strip()
+      # check ±30s step to avoid flakiness around step boundaries
+      now = int(machine.succeed("date +%s").strip())
+      codes = []
+      for offset in (-30, 0, 30):
+        t = machine.succeed(f"date -d @{now + offset} +%Y-%m-%dT%H:%M:%S").strip()
+        code = machine.succeed(f"oathtool --totp --base32 --now {t} {secret}").strip()
+        codes.append(code)
+      assert totp in codes, f"{totp} not in {codes!r} at epoch {now!r}"
+
+    with subtest("calculate with --time prints the calculation time"):
+      out = machine.succeed("tpm2-totp -t calculate").strip()
+      assert re.search(r"^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}: \d{6}$", out)
+
+    with subtest("changing a sealed PCR invalidates the TOTP"):
+      machine.succeed("${pcrExtendCmd}")
+      machine.fail("tpm2-totp calculate")
+
+    with subtest("recover with the correct password returns the original secret"):
+      out = machine.succeed("tpm2-totp ${totpPassword} recover")
+      recovered_secret = extract_secret(out)
+      assert recovered_secret == secret, f"recovered secret {recovered_secret!r} != original secret {secret!r}"
+
+    with subtest("recover with a wrong password fails"):
+      machine.fail("tpm2-totp ${totpInvalidPassword} recover")
+
+    with subtest("reseal to the current PCR values restores calculate"):
+      machine.succeed("tpm2-totp ${totpPassword} ${cfg.sealArgs} reseal")
+      machine.succeed("tpm2-totp calculate")
+
+    with subtest("clean removes the secret and calculate fails"):
+      machine.succeed("tpm2-totp clean")
+      machine.fail("tpm2-totp calculate")
+  '';
+
+}
diff --git a/nixos/tests/tpm2-totp/default.nix b/nixos/tests/tpm2-totp/default.nix
new file mode 100644
index 000000000000..248efb907879
--- /dev/null
+++ b/nixos/tests/tpm2-totp/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+{
+  cli = runTest ./cli.nix;
+  plymouth = runTest ./plymouth.nix;
+}
diff --git a/nixos/tests/tpm2-totp/plymouth.nix b/nixos/tests/tpm2-totp/plymouth.nix
new file mode 100644
index 000000000000..c6375455f0be
--- /dev/null
+++ b/nixos/tests/tpm2-totp/plymouth.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  ...
+}:
+let
+  cfg = config.test-tpm2-totp;
+in
+{
+
+  _class = "nixosTest";
+
+  imports = [
+    ./_common.nix
+  ];
+
+  name = "tpm2-totp-plymouth";
+
+  # to verify TOTP digits on the plymouth screen
+  enableOCR = true;
+
+  nodes.machine =
+    { config, ... }:
+    {
+
+      # minimal enablement of tpm2-totp module
+      boot = {
+        initrd.systemd.enable = true;
+        plymouth = {
+          enable = true;
+          tpm2-totp.enable = true;
+        };
+      };
+
+      # required for manual TOTP calculation in initrd by testScript
+      boot.initrd.systemd.extraBin.tpm2-totp = "${config.boot.plymouth.tpm2-totp.package}/bin/tpm2-totp";
+
+      # pause boot for test inspection
+      testing.initrdBackdoor = true;
+
+    };
+
+  testScript = ''
+    import re
+
+    # required for later reboot
+    machine.start(allow_reboot=True)
+
+    with subtest("mirror typical tpm2-totp setup flow"):
+      machine.wait_for_unit("initrd.target")
+      machine.switch_root()
+      machine.wait_for_unit("multi-user.target")
+      # seal without password for recovery should also work
+      machine.succeed("tpm2-totp ${cfg.sealArgs} generate")
+
+    with subtest("reboot into initrd"):
+      machine.reboot()
+      machine.wait_for_unit("initrd.target")
+
+    with subtest("plymouth-tpm2-totp.service runs in initrd"):
+      machine.wait_for_unit("plymouth-tpm2-totp.service")
+      machine.succeed("systemctl is-active plymouth-tpm2-totp.service")
+
+    with subtest("TOTP can be calculated in initrd"):
+      out = machine.succeed("tpm2-totp calculate").strip()
+      assert re.search(r"^\d{6}$", out), f"no 6-digit TOTP found in: {out!r}"
+
+    with subtest("plymouth displays TOTP digits on the screen"):
+      # not match against exact expected TOTP as may have already changed by the time OCR was successful
+      machine.wait_for_text(r"\d{6}")
+
+    with subtest("confirm full boot still works"): # test just in case
+      machine.switch_root()
+      machine.wait_for_unit("multi-user.target")
+  '';
+
+}
