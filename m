From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nullmailer: init
Date: Fri, 17 Oct 2025 07:46:22 +0000
Message-ID: <452850.patch.f77e2d97a4b7@nixpkgs.nixlore.dev>
In-Reply-To: <452850@nixpkgs.nixlore.dev>
References: <452850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452850/commits/f77e2d97a4b7b3ac49bef1a9db7922080c9effa2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/nullmailer.nix             | 85 ++++++++++++++++++++++++++
 pkgs/by-name/nu/nullmailer/package.nix |  3 +
 3 files changed, 89 insertions(+)
 create mode 100644 nixos/tests/nullmailer.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9eac63329dff..5283aef81b74 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1228,6 +1228,7 @@ in
   ntfy-sh-migration = handleTest ./ntfy-sh-migration.nix { };
   ntpd = runTest ./ntpd.nix;
   ntpd-rs = runTest ./ntpd-rs.nix;
+  nullmailer = runTest ./nullmailer.nix;
   nushell = runTest ./nushell.nix;
   nvidia-container-toolkit = runTest ./nvidia-container-toolkit.nix;
   nvme-rs = runTest ./nvme-rs.nix;
diff --git a/nixos/tests/nullmailer.nix b/nixos/tests/nullmailer.nix
new file mode 100644
index 000000000000..19e941226429
--- /dev/null
+++ b/nixos/tests/nullmailer.nix
@@ -0,0 +1,85 @@
+{ lib, ... }:
+{
+  name = "nullmailer";
+
+  meta = {
+    maintainers = with lib.maintainers; [ h7x4 ];
+  };
+
+  nodes = {
+    mail =
+      { config, ... }:
+      {
+        imports = [ ./common/user-account.nix ];
+
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          firewall.allowedTCPPorts = [ 25 ];
+          domain = "example.com";
+          hosts."10.0.0.2" = [ "machine.example.com" ];
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.1/24";
+        };
+
+        services.postfix = {
+          enable = true;
+
+          localRecipients = [ "alice" ];
+
+          settings = {
+            main = {
+              myhostname = config.networking.hostName;
+              mydomain = config.networking.domain;
+              mynetworks = [ "0.0.0.0/0" ];
+              mydestination = [ "$mydomain" ];
+
+              smtpd_recipient_restrictions = "permit_mynetworks, reject";
+            };
+          };
+        };
+      };
+
+    machine =
+      { config, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          domain = "example.com";
+          hosts."10.0.0.1" = [ "mail.example.com" ];
+        };
+
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.2/24";
+        };
+
+        services.nullmailer = {
+          enable = true;
+          config = {
+            me = "${config.networking.fqdn}";
+            remotes = "mail.example.com smtp --port=25";
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_open_port(25, "mail.example.com")
+    machine.wait_for_unit("nullmailer.service")
+    machine.succeed('printf "To: alice@example.com\r\n\r\nthis is the body of the email" | sendmail -t -i -f sender@example.com')
+
+    mail.wait_for_console_text("delivered to maildir")
+    print(mail.succeed("grep 'this is the body of the email' /var/spool/mail/alice/new/*"))
+  '';
+}
diff --git a/pkgs/by-name/nu/nullmailer/package.nix b/pkgs/by-name/nu/nullmailer/package.nix
index 08a6333df655..563366d72112 100644
--- a/pkgs/by-name/nu/nullmailer/package.nix
+++ b/pkgs/by-name/nu/nullmailer/package.nix
@@ -4,6 +4,7 @@
   lib,
   tls ? true,
   gnutls,
+  nixosTests,
 }:
 
 gccStdenv.mkDerivation (finalAttrs: {
@@ -42,6 +43,8 @@ gccStdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.nixos = nixosTests.nullmailer;
+
   meta = {
     homepage = "http://untroubled.org/nullmailer/";
     description = ''
