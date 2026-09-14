From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/goeland: init
Date: Mon, 14 Sep 2026 08:46:35 +0000
Message-ID: <563136.patch.9e5200edb64a@nixpkgs.nixlore.dev>
In-Reply-To: <563136@nixpkgs.nixlore.dev>
References: <563136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563136/commits/9e5200edb64a87b8cb9a7e821a17636bcf61af37
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |   1 +
 nixos/tests/goeland.nix             | 106 ++++++++++++++++++++++++++++
 pkgs/by-name/go/goeland/package.nix |   3 +
 3 files changed, 110 insertions(+)
 create mode 100644 nixos/tests/goeland.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..48a67cbe617c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -774,6 +774,7 @@ in
   gocd-server = runTest ./gocd-server.nix;
   gocron = runTest ./gocron.nix;
   gocryptfs = runTest ./gocryptfs.nix;
+  goeland = runTest ./goeland.nix;
   gokapi = runTest ./gokapi.nix;
   gollum = runTest ./gollum.nix;
   gonic = runTest ./gonic.nix;
diff --git a/nixos/tests/goeland.nix b/nixos/tests/goeland.nix
new file mode 100644
index 000000000000..7d1015025074
--- /dev/null
+++ b/nixos/tests/goeland.nix
@@ -0,0 +1,106 @@
+{ pkgs, ... }:
+let
+  articleTitle = "Hello from the test feed";
+
+  # goeland refuses to fetch local and private IPs:
+  # https://github.com/slurdge/goeland/blob/3eb263bcb2c6617c74326f629efa9075f1f40783/internal/goeland/httpget/httpget.go#L75-L77
+  feedAddress = "203.0.113.1";
+  machineAddress = "203.0.113.2";
+in
+{
+  name = "goeland";
+  meta.maintainers = with pkgs.lib.maintainers; [ h7x4 ];
+
+  containers = {
+    feed = {
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        useHostResolvConf = false;
+        firewall.allowedTCPPorts = [ 80 ];
+      };
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "${feedAddress}/24";
+      };
+
+      services.nginx = {
+        enable = true;
+        virtualHosts."feed.local".root = pkgs.writeTextDir "rss.xml" ''
+          <?xml version="1.0" encoding="UTF-8"?>
+          <rss version="2.0">
+            <channel>
+              <title>Dummy feed</title>
+              <link>http://feed.local/</link>
+              <description>Dummy feed for testing</description>
+              <item>
+                <title>${articleTitle}</title>
+                <link>http://feed.local/article.html</link>
+                <guid>http://feed.local/article.html</guid>
+                <description>The lazy fox jumps over the quick brown dog</description>
+              </item>
+            </channel>
+          </rss>
+        '';
+      };
+    };
+
+    machine =
+      { config, ... }:
+      {
+        imports = [ ./common/user-account.nix ];
+
+        networking = {
+          useNetworkd = true;
+          useDHCP = false;
+          useHostResolvConf = false;
+          domain = "example.com";
+          hosts.${feedAddress} = [ "feed.local" ];
+        };
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "${machineAddress}/24";
+        };
+
+        services.postfix = {
+          enable = true;
+          settings.main.mydestination = [ config.networking.domain ];
+        };
+
+        services.goeland = {
+          enable = true;
+          settings = {
+            loglevel = "trace";
+            email = {
+              host = "127.0.0.1";
+              port = 25;
+              authentication = "none";
+              encryption = "none";
+            };
+            sources.feed = {
+              type = "feed";
+              url = "http://feed.local/rss.xml";
+              allow-insecure = true;
+              filters = [ "all" ];
+            };
+            pipes.feed = {
+              source = "feed";
+              destination = "email";
+              email_from = "goeland@example.com";
+              email_to = [ "alice@${config.networking.domain}" ];
+            };
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    feed.wait_for_open_port(80)
+    machine.wait_for_unit("postfix.service")
+    machine.systemctl("start goeland.service")
+
+    machine.wait_until_succeeds("grep -qr '${articleTitle}' /var/spool/mail/alice/")
+  '';
+}
diff --git a/pkgs/by-name/go/goeland/package.nix b/pkgs/by-name/go/goeland/package.nix
index 965a9a3fc4bb..0eb4c89e3118 100644
--- a/pkgs/by-name/go/goeland/package.nix
+++ b/pkgs/by-name/go/goeland/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -23,6 +24,8 @@ buildGoModule (finalAttrs: {
     "-X github.com/slurdge/goeland/version.GitCommit=${finalAttrs.version}"
   ];
 
+  passthru.tests.nixos = nixosTests.goeland;
+
   meta = {
     description = "Alternative to rss2email written in golang with many filters";
     mainProgram = "goeland";
