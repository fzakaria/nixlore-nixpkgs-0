From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mihomo: add `bindPrivilegedPorts` option
Date: Sun, 06 Dec 2026 14:09:05 +0000
Message-ID: <580494.r6211085248@nixpkgs.nixlore.dev>
In-Reply-To: <580494@nixpkgs.nixlore.dev>
References: <580494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580494#pullrequestreview-6211085248
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

welcome to nixpkgs. Otherwise LGTM.

Could you add test coverage for the new option? This is exactly the part that could silently regress — e.g. if PrivateUsers stops being disabled, CAP_NET_BIND_SERVICE becomes ineffective and nothing else would catch it.
Something like this in nixos/tests/mihomo.nix should work:

```patch
--- a/nixos/tests/mihomo.nix
+++ b/nixos/tests/mihomo.nix
@@ -13,10 +13,12 @@
 
     services.mihomo = {
       enable = true;
+      bindPrivilegedPorts = true;
       configFile = pkgs.writeTextFile {
         name = "config.yaml";
         text = ''
           mixed-port: 7890
+          port: 53
           external-controller: 127.0.0.1:9090
           authentication:
           - "user:supersecret"
@@ -31,10 +33,12 @@
     machine.wait_for_unit("mihomo.service")
     machine.wait_for_open_port(80)
     machine.wait_for_open_port(7890)
+    machine.wait_for_open_port(53)
     machine.wait_for_open_port(9090)
 
     # Proxy
     machine.succeed("curl --fail --max-time 10 --proxy http://user:supersecret@localhost:7890 http://localhost")
+    machine.succeed("curl --fail --max-time 10 --proxy http://user:supersecret@localhost:53 http://localhost")
     machine.succeed("curl --fail --max-time 10 --proxy socks5://user:supersecret@localhost:7890 http://localhost")
     machine.fail("curl --fail --max-time 10 --proxy http://user:supervillain@localhost:7890 http://localhost")
     machine.fail("curl --fail --max-time 10 --proxy socks5://user:supervillain@localhost:7890 http://localhost")
```

The test VM's net.ipv4.ip_unprivileged_port_start is 1024, so port 53 can only be opened if the capability is actually effective in the host network namespace — which also exercises the PrivateUsers = false override. The existing 7890/9090 assertions stay unchanged.
