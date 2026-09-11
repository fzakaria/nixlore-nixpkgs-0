From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/duplicity: init
Date: Fri, 11 Sep 2026 04:09:27 +0000
Message-ID: <562127.patch.57ae5acb5370@nixpkgs.nixlore.dev>
In-Reply-To: <562127@nixpkgs.nixlore.dev>
References: <562127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562127/commits/57ae5acb53706824e64bcb2f1245d89b6346c35b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/duplicity.nix             | 106 ++++++++++++++++++++++++++
 pkgs/by-name/du/duplicity/package.nix |   3 +
 3 files changed, 110 insertions(+)
 create mode 100644 nixos/tests/duplicity.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f62042715f11..7191505801c3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -583,6 +583,7 @@ in
   druid = handleTestOn [ "x86_64-linux" ] ./druid { };
   drupal = runTest ./drupal.nix;
   dublin-traceroute = runTest ./dublin-traceroute.nix;
+  duplicity = runTest ./duplicity.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
   e57inspector = import ./e57inspector.nix { inherit pkgs runTest; };
   early-mount-options = runTest ./early-mount-options.nix;
diff --git a/nixos/tests/duplicity.nix b/nixos/tests/duplicity.nix
new file mode 100644
index 000000000000..6f5b2bdf44a7
--- /dev/null
+++ b/nixos/tests/duplicity.nix
@@ -0,0 +1,106 @@
+{ pkgs, lib, ... }:
+
+let
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilPrivateKey
+    snakeOilPublicKey
+    snakeOilEd25519PrivateKey
+    snakeOilEd25519PublicKey
+    ;
+
+  keepFile = "keep.txt";
+  keepFileData = "This file should be backed up.";
+  excludedFile = "secret.txt";
+  excludedFileData = "Should not be backed up!";
+in
+{
+  name = "duplicity";
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
+  containers.client =
+    let
+      dataDir = "/data";
+    in
+    {
+      systemd.tmpfiles.settings."10-duplicity-test" = {
+        ${dataDir}.d.mode = "0600";
+        "${dataDir}/${keepFile}".f = {
+          mode = "0644";
+          argument = keepFileData;
+        };
+        "${dataDir}/${excludedFile}".f = {
+          mode = "0644";
+          argument = excludedFileData;
+        };
+      };
+
+      programs.ssh = {
+        systemd-ssh-proxy.enable = false;
+        knownHosts.server = {
+          hostNames = [ "server" ];
+          publicKey = snakeOilPublicKey;
+        };
+        extraConfig = ''
+          Host server
+            IdentityFile ${snakeOilEd25519PrivateKey}
+        '';
+      };
+
+      services.duplicity = {
+        enable = true;
+        root = dataDir;
+        exclude = [ "${dataDir}/${excludedFile}" ];
+        targetUrl = "scp://root@server//root/backup";
+        frequency = null; # triggered manually in the test script
+        fullIfOlderThan = "always";
+        extraFlags = [
+          "--no-encryption"
+          "--volsize"
+          "1"
+        ];
+      };
+    };
+
+  containers.server =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.duplicity ];
+
+      systemd.tmpfiles.settings."10-duplicity-test" = {
+        "/root/backup".d.mode = "0700";
+        "/root/restore".d.mode = "0700";
+      };
+
+      services.openssh = {
+        enable = true;
+        hostKeys = [
+          {
+            type = "ecdsa";
+            path = "${snakeOilPrivateKey}";
+          }
+        ];
+      };
+
+      users.users.root.openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
+    };
+
+  testScript = ''
+    start_all()
+
+    client.wait_for_unit("multi-user.target")
+    server.wait_for_unit("multi-user.target")
+    server.wait_for_open_port(22)
+
+    client.systemctl("start --wait duplicity.service")
+    client.fail("systemctl is-failed duplicity.service")
+
+    server.succeed(
+        "duplicity --no-encryption --volsize 1 restore file:///root/backup /root/restore"
+    )
+
+    server.succeed("test -f /root/restore/${keepFile}")
+    assert "${keepFileData}" in server.succeed("cat /root/restore/${keepFile}")
+
+    server.fail("test -e /root/restore/${excludedFile}")
+  '';
+}
diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 8e7b8698a1a4..8455d16e7c58 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -17,6 +17,7 @@
   getconf,
   testers,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -156,6 +157,8 @@ let
       tests.version = testers.testVersion {
         package = self;
       };
+
+      tests.nixos = nixosTests.duplicity;
     };
 
     meta = {
