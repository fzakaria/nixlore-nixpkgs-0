From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Thu, 18 Sep 2025 08:49:21 +0000
Message-ID: <440943.c3306327134@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3306327134
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this (`./lib/tests/modules.sh`) with Nix 2.28.5 and 2.31.1 on aarch64-darwin and x86_64-linux

Oh I almost forgot `%` is also valid in IPv6 addresses (https://datatracker.ietf.org/doc/html/rfc6874) and those are not yet supported/tested in the current implementation. Do we want to add this or no?

```patch
diff --git i/lib/tests/modules.sh w/lib/tests/modules.sh
index 50ed872fc9f9..64c9e75882d4 100755
--- i/lib/tests/modules.sh
+++ w/lib/tests/modules.sh
@@ -245,6 +245,8 @@ checkConfigOutput '"::ffff:192.0.2.1"' config.ipv6.ok10 ./types.nix
 checkConfigOutput '"::192.0.2.33"' config.ipv6.ok11 ./types.nix
 checkConfigOutput '"64:ff9b::192.0.2.33"' config.ipv6.ok12 ./types.nix
 checkConfigOutput '"2001:0DB8:0000:0000:0000:FF00:0042:8329"' config.ipv6.ok13 ./types.nix
+checkConfigOutput '"fe80::1%eth0"' config.ipv6.ok14 ./types.nix
+checkConfigOutput '"fe80::1%1"' config.ipv6.ok15 ./types.nix
 # Invalid IPv6 addresses
 checkConfigError "${IPV6_TYPE_ERROR}\"\"" config.ipv6.bad1 ./types.nix
 checkConfigError "${IPV6_TYPE_ERROR}\"gg::1\"" config.ipv6.bad2 ./types.nix
diff --git i/lib/tests/modules/types.nix w/lib/tests/modules/types.nix
index 811702d1bda0..10b6debb1862 100644
--- i/lib/tests/modules/types.nix
+++ w/lib/tests/modules/types.nix
@@ -59,6 +59,10 @@ in
     # Case variations
     ipv6.ok13 = "2001:0DB8:0000:0000:0000:FF00:0042:8329"; # All uppercase

+    # Zone index
+    ipv6.ok14 = "fe80::1%eth0"; # Link-local with zone index
+    ipv6.ok15 = "fe80::1%1"; # Link-local with numeric zone index
+
     # Bad IPv6 addresses
     ipv6.bad1 = ""; # Empty string
     ipv6.bad2 = "gg::1"; # Invalid hex
```
