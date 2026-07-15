From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/zsync: init
Date: Wed, 15 Jul 2026 06:07:32 +0000
Message-ID: <542091.patch.e2e684bf0218@nixpkgs.nixlore.dev>
In-Reply-To: <542091@nixpkgs.nixlore.dev>
References: <542091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542091/commits/e2e684bf02188fd185cbca6cb8c18a14745a59e5
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/zsync/default.nix                 |   4 +
 nixos/tests/zsync/httpd.nix                   | 172 ++++++++++++++++++
 .../zsync/testfile.bin.bad-checksum.zsync     | Bin 0 -> 2280 bytes
 nixos/tests/zsync/testfile.bin.zsync          | Bin 0 -> 2280 bytes
 pkgs/by-name/zs/zsync/0_8.nix                 |   4 +
 pkgs/by-name/zs/zsync/package.nix             |   2 +
 7 files changed, 183 insertions(+)
 create mode 100644 nixos/tests/zsync/default.nix
 create mode 100644 nixos/tests/zsync/httpd.nix
 create mode 100644 nixos/tests/zsync/testfile.bin.bad-checksum.zsync
 create mode 100644 nixos/tests/zsync/testfile.bin.zsync

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b5ce335f0bf..1fc238bc2641 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1909,6 +1909,7 @@ in
   zoom-us = runTest ./zoom-us.nix;
   zram-generator = runTest ./zram-generator.nix;
   zrepl = runTest ./zrepl.nix;
+  zsync = import ./zsync { inherit runTest; };
   zwave-js = runTest ./zwave-js.nix;
   zwave-js-ui = runTest ./zwave-js-ui.nix;
   # keep-sorted end
diff --git a/nixos/tests/zsync/default.nix b/nixos/tests/zsync/default.nix
new file mode 100644
index 000000000000..eba3ebeac63a
--- /dev/null
+++ b/nixos/tests/zsync/default.nix
@@ -0,0 +1,4 @@
+{ runTest }:
+{
+  httpd = runTest ./httpd.nix;
+}
diff --git a/nixos/tests/zsync/httpd.nix b/nixos/tests/zsync/httpd.nix
new file mode 100644
index 000000000000..08eea94fc000
--- /dev/null
+++ b/nixos/tests/zsync/httpd.nix
@@ -0,0 +1,172 @@
+{ pkgs, lib, ... }:
+let
+  dir = "/var/lib/zsync-httpd";
+  testFileLen = 281020;
+
+  zsyncPkg = pkgs.zsync_0_8;
+
+  zsync = lib.getExe zsyncPkg;
+  zsyncCheck = "${zsync} --no-check-certificate";
+  searchRegex = "used (\\d+) local, fetched (\\d+)";
+in
+{
+  name = "zsync-httpd";
+  meta.maintainers = [ lib.maintainers.ryand56 ];
+
+  interactive.sshBackdoor.enable = true;
+
+  nodes.machine = { lib, ... }: {
+    virtualisation.forwardPorts = [
+      {
+        from = "host";
+        host.port = 8081;
+        guest.port = 8081;
+      }
+      {
+        from = "host";
+        host.port = 8082;
+        guest.port = 8082;
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = [
+      8081
+      8082
+    ];
+
+    systemd.services.httpd = {
+      wantedBy = lib.mkForce [ ];
+      after = lib.mkForce [ ];
+
+      serviceConfig.User = lib.mkForce "root";
+    };
+
+    services.httpd = {
+      enable = true;
+      logDir = "${dir}/logs";
+
+      mpm = "worker";
+      extraModules = [ "http2" ];
+
+      extraConfig = ''
+        ThreadsPerChild 5
+        MaxRequestWorkers 5
+
+        Protocols h2 http/1.1
+
+        LogFormat "%h:%{remote}p %l %u %P %t %H %{SSL_PROTOCOL}x %{SSL_CIPHER}x \"%r\" %>s %b" zsynclog
+
+        Redirect permanent /target.dat2.zsync https://localhost:8082/target.dat.zsync
+        Redirect permanent /target.dat3 https://localhost:8082/target.dat
+
+        <AuthnProviderAlias file file1>
+            AuthUserFile "${dir}/data/with-auth/passwords"
+        </AuthnProviderAlias>
+
+        <Directory ${dir}/data/>
+            AuthType None
+            Require all granted
+        </Directory>
+
+        <Directory ${dir}/data/with-auth/>
+            AuthBasicProvider file1
+            AuthType basic
+            AuthName "ProtectedArea"
+            Require valid-user
+        </Directory>
+      '';
+
+      virtualHosts = {
+        localhost = {
+          listen = [
+            {
+              ip = "*";
+              port = 8081;
+            }
+          ];
+          documentRoot = "${dir}/data";
+          extraConfig = ''
+            CustomLog ${dir}/logs/access_log zsynclog
+          '';
+        };
+
+        "zsync.testing" = {
+          listen = [
+            {
+              ip = "*";
+              port = 8082;
+              ssl = true;
+            }
+          ];
+          sslServerCert = "${dir}/selfsigned.crt";
+          sslServerKey = "${dir}/selfsigned.key";
+          documentRoot = "${dir}/data";
+          extraConfig = ''
+            CustomLog ${dir}/logs/access_log zsynclog
+          '';
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    import re
+
+    machine.start()
+    machine.succeed("udevadm settle")
+    machine.wait_for_unit("multi-user.target")
+
+    machine.succeed("mkdir -p ${dir}/data")
+
+    machine.succeed("${lib.getExe pkgs.openssl} req -x509 -newkey rsa:2048 -keyout ${dir}/selfsigned.key -out ${dir}/selfsigned.crt -days 1 -nodes -subj /C=US/ST=Test/L=Test/O=Test/CN=zsync.testing")
+
+    machine.succeed("systemctl restart httpd.service")
+
+    with subtest("setup test file"):
+      machine.succeed("head -c ${toString testFileLen} /dev/zero | ${lib.getExe pkgs.openssl} enc -aes-256-ctr -nosalt -pass pass:\"zsynctest\" 2>/dev/null > ${dir}/data/testfile.bin")
+
+      machine.succeed("cp ${./testfile.bin.zsync} ${dir}/data/testfile.bin.zsync")
+      machine.succeed("cp ${./testfile.bin.bad-checksum.zsync} ${dir}/data/testfile.bin.bad-checksum.zsync")
+
+    with subtest("simple no local"):
+      o = machine.succeed("${zsyncCheck} -o /tmp/output-none https://localhost:8082/testfile.bin.zsync")
+
+      machine.succeed("cmp -s ${dir}/data/testfile.bin /tmp/output-none")
+
+      m = re.search(r"used (\d+) local, fetched (\d+)", o)
+      assert m and int(m.group(1)) == 0
+
+    with subtest("simple all local"):
+      machine.succeed("cp ${dir}/data/testfile.bin /tmp/seed")
+      o = machine.succeed("${zsyncCheck} -i /tmp/seed -o /tmp/output-all https://localhost:8082/testfile.bin.zsync")
+
+      machine.succeed("cmp -s ${dir}/data/testfile.bin /tmp/output-all")
+
+      m = re.search(r"${searchRegex}", o)
+      assert m and int(m.group(2)) == 0
+
+      machine.succeed("rm -rf /tmp/seed")
+
+    with subtest("simple some local"):
+      machine.succeed("head -c ${toString (testFileLen / 10)} ${dir}/data/testfile.bin | dd of=/tmp/seed bs=1M count=${toString (testFileLen / 5)}")
+      machine.succeed("head -c ${toString (testFileLen / 3)} ${dir}/data/testfile.bin | dd of=/tmp/seed bs=1M count=${toString (testFileLen / 3)}")
+
+      o = machine.succeed("${zsyncCheck} -i /tmp/seed -o /tmp/output-some https://localhost:8082/testfile.bin.zsync")
+
+      machine.succeed("cmp -s ${dir}/data/testfile.bin /tmp/output-some")
+
+      m = re.search(r"${searchRegex}", o)
+      assert m and int(m.group(1)) >= 0 and int(m.group(2)) >= 0
+
+    with subtest("bad checksum"):
+      machine.succeed("echo abcd > /tmp/bad-checksum")
+      o = machine.fail("${zsyncCheck} https://localhost:8082/testfile.bin.bad-checksum.zsync 2>&1")
+
+      assert "checksum mismatch" in o
+
+      machine.succeed("ls /tmp/bad-checksum")
+      size = int(machine.succeed("stat -c%s /tmp/bad-checksum"))
+
+      assert size == 5
+  '';
+}
diff --git a/nixos/tests/zsync/testfile.bin.bad-checksum.zsync b/nixos/tests/zsync/testfile.bin.bad-checksum.zsync
new file mode 100644
index 0000000000000000000000000000000000000000..0fd1f442c1c3d80402daed1e58899ae7a141953d
GIT binary patch
literal 2280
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
XTySXJ;Z=ucD;!#OXu_c$4=yeMn`e_S

literal 0
HcmV?d00001

diff --git a/nixos/tests/zsync/testfile.bin.zsync b/nixos/tests/zsync/testfile.bin.zsync
new file mode 100644
index 0000000000000000000000000000000000000000..aaf40309d781623bbe0b454e4ab989083114224f
GIT binary patch
literal 2280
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
XTySXJ;Z=ucD;!#OXu_c$4=yeM24|D_

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/zs/zsync/0_8.nix b/pkgs/by-name/zs/zsync/0_8.nix
index 1dbceb04b3d6..4770dc17ef9a 100644
--- a/pkgs/by-name/zs/zsync/0_8.nix
+++ b/pkgs/by-name/zs/zsync/0_8.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,6 +26,8 @@ buildGoModule (finalAttrs: {
     "internal/*"
   ];
 
+  passthru.tests = nixosTests.zsync;
+
   meta = {
     description = "File distribution system using the rsync algorithm";
     homepage = "https://github.com/cph6/zsync";
diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
index 1f3e714f6329..7061670ea79c 100644
--- a/pkgs/by-name/zs/zsync/package.nix
+++ b/pkgs/by-name/zs/zsync/package.nix
@@ -5,6 +5,8 @@
   autoreconfHook,
   openssl,
   perl,
+
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
