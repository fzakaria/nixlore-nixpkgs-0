From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/netbird: Coturn UDP entry using TLS port
Date: Thu, 12 Mar 2026 03:42:30 +0000
Message-ID: <499137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499137
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

# The bug

TURN wasn't working with Netbird for my nat'd clients. After investigating I discovered an odd default: https://github.com/NixOS/nixpkgs/blob/9dcb002ca1690658be4a04645215baea8b95f31d/nixos/modules/services/networking/netbird/server.nix#L57-L65

The `TURNConfig` has a single server entry for UDP, but then uses `coturn.tls-listening-port` (default 5349). I don't even know if this would work if my firewall let 5349 over UDP through, but this is wrong: it should be  UDP over `coturn.listening-port` (default 3478).

# The fix
The fix seems pretty simple: https://github.com/NixOS/nixpkgs/blob/9dcb002ca1690658be4a04645215baea8b95f31d/nixos/modules/services/networking/netbird/server.nix#L59 should be changed to:
```nix
turnPort = config.services.coturn.listening-port;
```
# Workaround
I implemented a workaround and verified that it fixes my issue:
```nix
{
    services.netbird.server = {
      # ...

      management = {
        # ...
        settings = {
          TURNConfig.Turns = lib.mkForce [
            {
              Proto = "udp";
              URI = "turn:${cfg.turnDomain}:${toString cfg.turnPort}";
              Username = "netbird";
              Password._secret = cfg.coturnPasswordPath;
            }
          ];
}
```
Which for me evals to:
```json
  "TURNConfig": {
    "Secret": {
      "_secret": "<redacted>"
    },
    "Turns": [
      {
        "Password": {
          "_secret": "<redacted>"
        },
        "Proto": "udp",
        "URI": "turn:<redacted>:3478",
        "Username": "netbird"
      }
    ]
  }
```
With this fix, on my NAT'd (nixos) client:

BEFORE:

`$(ls /nix/store/*/bin/netbird) status --daemon-addr unix:///var/run/netbird-default/sock` shows:
```
  Relays:
    [stun:<redacted-public-ip>:3478] is Checking...
    [turn:<redacted-netbird-fqdn>:5349?transport=udp] is Checking...
  Peers count: 0/2 Connected
```
AFTER:

`$(ls /nix/store/*/bin/netbird) status --daemon-addr unix:///var/run/netbird-default/sock` shows:
```
Relays: 2/2 Available
...
Peers count: 1/2 Connected
```
### Steps to reproduce

It's a little hard to have a minimal repro here since you need a full netbird setup, but the rough points are:
- nixos netbird server
- have a NAT'd client
- try to connect to (i.e. ping) the NAT'd client from another peer, verify you can't
- run `netbird status -d` on the NAT'd client and observe no peers have connected
- run `journalctl -u netbird-default` on the NAT'd client and observe

### Expected behaviour

TURN should work out of the box with netbird server. Clients should connect to the TURN server URI as provided by the mgmt server.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

My netbird server is in a microvm with a read-only store, so this is the command run on the microvm's host:
```
# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260221.afbbf77`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/wl5m60vn27dl0dnqrwif4jam4zy86inq-source`
```
### Notify maintainers

@PatrickDaG

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499137
