From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/netbird: default client works with a default route peer, other clients don't
Date: Mon, 03 Aug 2026 18:18:39 +0000
Message-ID: <548889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548889
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I connect the default client to a network with a peer supplying a default route, all works.
If instead I start an other client with the exact same /var/lib/netbird content, the client is not able to connect als the management endpoint is not reachable. 

Testing the "other" client with a single ip route in the network, works fine too.

ps. I switch to the unstable package, as the stable already had the same problem.

### Steps to reproduce

```
  services.resolved = {
    enable = true;
    dnssec = "true";
    domains = [ "~." ];
  };

 services.netbird.enable = true;
 services.netbird.clients.default.autoStart = false;
 services.netbird.package = pkgs.unstable.netbird;
 services.netbird.clients.default.environment = {
     NB_DISABLE_AUTO_CONNECT = "true";
 };

 services.netbird.clients.vpn_full = {
   autoStart = false;
   environment = {
     NB_DISABLE_AUTO_CONNECT = "true";
   };
   port = 51821;
 };

```
1. cp /var/lib/netbird/* /var/lib/netbird-vpn_full/
2. netbird up
3. find working uplink and all being routed trough the default gw peer
4. netbird down
5. netbird-full_vpn up
6. find broken uplink

```
netbird-vpn_full status
OS: linux/amd64
Daemon version: 0.76.0
CLI version: 0.76.0
Profile: default
Management: Disconnected, reason: rpc error: code = Unavailable desc = error reading from server: read tcp 192.168.6.87:59558->xxx:443: read: connection timed out
Signal: Disconnected, reason: rpc error: code = Unavailable desc = error reading from server: read tcp 192.168.6.87:59568->xxx:443: read: connection timed out
Relays: 1/2 Available
Nameservers: 0/0 Available
FQDN: xxx110-35.netbird.selfhosted
NetBird IP: 100.122.110.35/16
NetBird IPv6: xxx/64
Interface type: Kernel
Wireguard port: 51823
Quantum resistance: false
Lazy connection: false
SSH Server: Disabled
Networks: -
Peers count: 2/6 Connected
```




### Expected behaviour

A netbird client besides default should handle a default route peer.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.05 (Yarara), 26.05.20260803.531670d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/n9wxc8k0i5jiwpaqmw3xblgjxh9k7mbm-source`

```

### Notify maintainers


nazarewk
Krzysztof Nazarewski 
nixpkgs@kdn.im
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548889
