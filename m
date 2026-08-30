From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/phrog: init
Date: Sun, 30 Aug 2026 13:10:41 +0000
Message-ID: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
In-Reply-To: <558022@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022/commits/b66898c24b18c889f212e704846d837c22963ac6
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/phrog.nix     | 47 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 nixos/tests/phrog.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..436a05ae355e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1506,6 +1506,7 @@ in
     inherit runTest;
     php = pkgs.php86;
   };
+  phrog = runTest ./phrog.nix;
   phylactery = runTest ./web-apps/phylactery.nix;
   pict-rs = runTest ./pict-rs.nix;
   pihole-ftl = import ./pihole-ftl { inherit runTest; };
diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
new file mode 100644
index 000000000000..2d91334f5877
--- /dev/null
+++ b/nixos/tests/phrog.nix
@@ -0,0 +1,47 @@
+{ lib, ... }:
+{
+  name = "phrog";
+  meta = with lib.maintainers; {
+    maintainers = [
+      marcusramberg
+    ];
+  };
+
+  nodes.machine = {
+    users.users.alice = {
+      isNormalUser = true;
+      password = "1234";
+      uid = 1000;
+    };
+
+    # Required for wayland to work with Lemurs
+    services.seatd.enable = true;
+    environment.sessionVariables = {
+      WLR_RENDERER_ALLOW_SOFTWARE = "1";
+    };
+    users.users.alice.extraGroups = [ "seat" ];
+
+    services.displayManager.phrog.enable = true;
+
+    programs.river-classic.enable = true;
+  };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_until_succeeds("pgrep -f 'phrog.*tty1'")
+    machine.screenshot("1 postboot")
+
+    with subtest("Log in as alice to river"):
+      machine.wait_for_text("Password:")
+      machine.screenshot("2 prelogin")
+      machine.send_chars("1234\n")
+      machine.wait_until_succeeds("pgrep -u alice river")
+      machine.sleep(5)
+      machine.succeed("pgrep -u alice river")
+      machine.screenshot("3 postlogin")
+  '';
+}
