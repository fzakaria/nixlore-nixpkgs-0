From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] nixos/tpm2: move tpm2 tests to own directory
Date: Mon, 23 Feb 2026 15:07:21 +0000
Message-ID: <493357.patch.58eb78365492@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/58eb783654920f1fc85de32bcd6357f16053c705
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  2 +-
 nixos/tests/tpm2.nix            | 74 -------------------------------
 nixos/tests/tpm2/default.nix    |  4 ++
 nixos/tests/tpm2/tpm2-abrmd.nix | 78 +++++++++++++++++++++++++++++++++
 4 files changed, 83 insertions(+), 75 deletions(-)
 delete mode 100644 nixos/tests/tpm2.nix
 create mode 100644 nixos/tests/tpm2/default.nix
 create mode 100644 nixos/tests/tpm2/tpm2-abrmd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0ad508dd87ec..9cf7fa3fe834 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1633,7 +1633,7 @@ in
   tomcat = runTest ./tomcat.nix;
   tor = runTest ./tor.nix;
   tpm-ek = handleTest ./tpm-ek { };
-  tpm2 = runTest ./tpm2.nix;
+  tpm2 = import ./tpm2 { inherit runTest; };
   traccar = runTest ./traccar.nix;
   # tracee requires bpf
   tracee = handleTestOn [ "x86_64-linux" ] ./tracee.nix { };
diff --git a/nixos/tests/tpm2.nix b/nixos/tests/tpm2.nix
deleted file mode 100644
index e38020f6e5ba..000000000000
--- a/nixos/tests/tpm2.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ lib, pkgs, ... }:
-{
-  name = "tpm2";
-
-  nodes.machine =
-    { config, pkgs, ... }:
-    {
-      virtualisation = {
-        mountHostNixStore = true;
-        useEFIBoot = true;
-        tpm.enable = true;
-      };
-
-      users.users = {
-        tss-user = {
-          isNormalUser = true;
-          extraGroups = [ "tss" ];
-        };
-      };
-
-      security.sudo.wheelNeedsPassword = false;
-
-      security.tpm2 = {
-        enable = true;
-        pkcs11.enable = true;
-        abrmd.enable = true;
-        tctiEnvironment.enable = true;
-        tctiEnvironment.interface = "tabrmd";
-        fapi.ekCertLess = true;
-      };
-
-      environment.systemPackages = [
-        pkgs.tpm2-tools
-        pkgs.openssl
-      ];
-    };
-
-  testScript = ''
-    machine.start()
-    machine.wait_for_unit("multi-user.target")
-
-    with subtest("tabrmd service started properly"):
-        machine.succeed('[ `systemctl show tpm2-abrmd.service --property=Result` = "Result=success" ]')
-        machine.succeed('[ `journalctl -b -u tpm2-abrmd.service | grep -c "Starting"` = "1" ]')
-
-    with subtest("tpm2 cli works"):
-        machine.succeed('tpm2 createprimary --hierarchy=o --key-algorithm=aes256 --attributes="fixedtpm|fixedparent|sensitivedataorigin|userwithauth|restricted|decrypt" --key-context=owner_root_key.ctx')
-        machine.succeed('tpm2 create --parent-context=owner_root_key.ctx --key-algorithm=ecc256:ecdsa-sha256:null --attributes="fixedtpm|fixedparent|sensitivedataorigin|userwithauth|restricted|sign" --key-context=ecc_sign_key.ctx --creation-ticket=ecc_sign_key-creation_ticket.bin -f pem --output=ecc_sign_key_public.pem')
-        machine.succeed('echo "A very important message." > message.txt')
-        machine.succeed('tpm2 sign --key-context=ecc_sign_key.ctx --hash-algorithm=sha256 -f plain --signature message_signature.bin message.txt')
-        machine.succeed('openssl dgst -verify ecc_sign_key_public.pem -signature message_signature.bin message.txt')
-        machine.succeed('echo "evil addition!" >> message.txt')
-        machine.fail('openssl dgst -verify ecc_sign_key_public.pem -signature message_signature.bin message.txt')
-
-    def format_command(command, user):
-        return f"runuser -u {user} -- bash -c '{command}'"
-    def succeedu(command,user):
-        return machine.succeed(format_command(command,user))
-    def failu(command,user):
-        return machine.fail(format_command(command,user))
-
-    with subtest("tss2 cli works"):
-        machine.succeed('tss2 provision')
-        succeedu('tss2 createkey --path=HS/SRK/sign --type=sign --authValue=""',"tss-user")
-        succeedu('tss2 gettpmblobs --path=HS/SRK/sign --tpm2bPublic=$HOME/sign_key_public.bin',"tss-user")
-        succeedu('tpm2 print -t TPM2B_PUBLIC -f pem $HOME/sign_key_public.bin > $HOME/sign_key_public.pem',"tss-user")
-        succeedu('echo "A very important message." > $HOME/message.txt',"tss-user")
-        succeedu('tpm2 hash --hash-algorithm=sha256 --output=$HOME/message_hash.bin $HOME/message.txt',"tss-user")
-        succeedu('tss2 sign --keyPath=HS/SRK/sign --digest=$HOME/message_hash.bin --signature=$HOME/message_signature.bin',"tss-user")
-        succeedu('openssl dgst -verify $HOME/sign_key_public.pem -signature $HOME/message_signature.bin $HOME/message.txt',"tss-user")
-        succeedu('echo "evil addition!" >> $HOME/message.txt',"tss-user")
-        failu('openssl dgst -verify $HOME/sign_key_public.pem -signature $HOME/message_signature.bin $HOME/message.txt',"tss-user")
-  '';
-}
diff --git a/nixos/tests/tpm2/default.nix b/nixos/tests/tpm2/default.nix
new file mode 100644
index 000000000000..724afad301e3
--- /dev/null
+++ b/nixos/tests/tpm2/default.nix
@@ -0,0 +1,4 @@
+{ runTest }:
+{
+  abrmd = runTest ./tpm2-abrmd.nix;
+}
diff --git a/nixos/tests/tpm2/tpm2-abrmd.nix b/nixos/tests/tpm2/tpm2-abrmd.nix
new file mode 100644
index 000000000000..f0d28d932756
--- /dev/null
+++ b/nixos/tests/tpm2/tpm2-abrmd.nix
@@ -0,0 +1,78 @@
+{ lib, pkgs, ... }:
+{
+  name = "tpm2";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      virtualisation = {
+        mountHostNixStore = true;
+        useEFIBoot = true;
+        tpm.enable = true;
+      };
+
+      users.users = {
+        tss-user = {
+          isNormalUser = true;
+          extraGroups = [ "tss" ];
+        };
+      };
+
+      security.sudo.wheelNeedsPassword = false;
+
+      security.tpm2 = {
+        enable = true;
+        pkcs11.enable = true;
+        abrmd.enable = true;
+        tctiEnvironment.enable = true;
+        tctiEnvironment.interface = "tabrmd";
+        fapi.ekCertLess = true;
+      };
+
+      environment.systemPackages = [
+        pkgs.tpm2-tools
+        pkgs.openssl
+      ];
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("/dev/tpmrm0 has correct ownership"):
+        machine.succeed('[ `stat -c "%U" /dev/tpmrm0` = "tss" ]')
+        machine.succeed('[ `stat -c "%G" /dev/tpmrm0` = "tss" ]')
+
+    with subtest("tabrmd service started properly"):
+        machine.succeed('[ `systemctl show tpm2-abrmd.service --property=Result` = "Result=success" ]')
+        machine.succeed('[ `journalctl -b -u tpm2-abrmd.service | grep -c "Starting"` = "1" ]')
+
+    with subtest("tpm2 cli works"):
+        machine.succeed('tpm2 createprimary --hierarchy=o --key-algorithm=aes256 --attributes="fixedtpm|fixedparent|sensitivedataorigin|userwithauth|restricted|decrypt" --key-context=owner_root_key.ctx')
+        machine.succeed('tpm2 create --parent-context=owner_root_key.ctx --key-algorithm=ecc256:ecdsa-sha256:null --attributes="fixedtpm|fixedparent|sensitivedataorigin|userwithauth|restricted|sign" --key-context=ecc_sign_key.ctx --creation-ticket=ecc_sign_key-creation_ticket.bin -f pem --output=ecc_sign_key_public.pem')
+        machine.succeed('echo "A very important message." > message.txt')
+        machine.succeed('tpm2 sign --key-context=ecc_sign_key.ctx --hash-algorithm=sha256 -f plain --signature message_signature.bin message.txt')
+        machine.succeed('openssl dgst -verify ecc_sign_key_public.pem -signature message_signature.bin message.txt')
+        machine.succeed('echo "evil addition!" >> message.txt')
+        machine.fail('openssl dgst -verify ecc_sign_key_public.pem -signature message_signature.bin message.txt')
+
+    def format_command(command, user):
+        return f"runuser -u {user} -- bash -c '{command}'"
+    def succeedu(command,user):
+        return machine.succeed(format_command(command,user))
+    def failu(command,user):
+        return machine.fail(format_command(command,user))
+
+    with subtest("tss2 cli works"):
+        machine.succeed('tss2 provision')
+        succeedu('tss2 createkey --path=HS/SRK/sign --type=sign --authValue=""',"tss-user")
+        succeedu('tss2 gettpmblobs --path=HS/SRK/sign --tpm2bPublic=$HOME/sign_key_public.bin',"tss-user")
+        succeedu('tpm2 print -t TPM2B_PUBLIC -f pem $HOME/sign_key_public.bin > $HOME/sign_key_public.pem',"tss-user")
+        succeedu('echo "A very important message." > $HOME/message.txt',"tss-user")
+        succeedu('tpm2 hash --hash-algorithm=sha256 --output=$HOME/message_hash.bin $HOME/message.txt',"tss-user")
+        succeedu('tss2 sign --keyPath=HS/SRK/sign --digest=$HOME/message_hash.bin --signature=$HOME/message_signature.bin',"tss-user")
+        succeedu('openssl dgst -verify $HOME/sign_key_public.pem -signature $HOME/message_signature.bin $HOME/message.txt',"tss-user")
+        succeedu('echo "evil addition!" >> $HOME/message.txt',"tss-user")
+        failu('openssl dgst -verify $HOME/sign_key_public.pem -signature $HOME/message_signature.bin $HOME/message.txt',"tss-user")
+  '';
+}
