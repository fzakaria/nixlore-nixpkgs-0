From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: 1.98.0 (including 1.98.1) breaks MagicDNS on Linux; update to 1.98.2
Date: Sat, 16 May 2026 03:57:23 +0000
Message-ID: <520715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520715
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`services.tailscale` on nixos-unstable currently packages Tailscale `1.98.0`.
On my NixOS system, this version breaks MagicDNS when using the NixOS
Tailscale module with `systemd-resolved` and NetworkManager.

At boot, `tailscaled` first generates a correct `systemd-resolved`
configuration using Tailscale's local MagicDNS resolver:

```text
dns: OScfg: {Nameservers:[100.100.100.100 fd7a:115c:a1e0::53] SearchDomains:[tail1bf0cc.ts.net.] MatchDomains:[tail1bf0cc.ts.net. ts.net.]+65arpa}
```

Immediately afterward, it rewrites the resolved configuration to public
`ts.net` resolvers:

```text
dns: OScfg: {Nameservers:[199.247.155.53 2620:111:8007::53] SearchDomains:[tail1bf0cc.ts.net.] MatchDomains:[ts.net.]}
```

Those public resolvers are unreachable on this network, so MagicDNS fails and
`tailscale status` reports:

```text
# Health check:
#     - Tailscale can't reach the configured DNS servers. Internet connectivity may be affected.
```

This appears to match a known upstream regression in Tailscale `1.98.0`.
Tailscale's changelog says `1.98.2` fixes Linux MagicDNS handling after network
changes. Tailscale `1.98.1` should probably be skipped because the upstream
changelog says that release was withdrawn due to another Linux MagicDNS issue.

Current nixpkgs state checked locally:

```text
$ nix eval --raw path:/etc/nixos#nixosConfigurations.UnSpecialSnowflake.pkgs.tailscale.version
1.98.0

$ tailscale version
1.98.0
  long version: 1.98.0
  go version: go1.26.2
```

I also checked current nixpkgs issue/PR search and did not find an existing
issue or PR specifically for `tailscale 1.98.0`/`1.98.2` or this MagicDNS
regression. The closest existing issues I found were older/general MagicDNS or
systemd-resolved issues:

- https://github.com/NixOS/nixpkgs/issues/247377
- https://github.com/NixOS/nixpkgs/issues/104414

Those do not appear to cover this packaged-version regression.

### Steps to reproduce

1. Use nixos-unstable where `pkgs.tailscale.version` is `1.98.0`.
2. Enable Tailscale normally:

   ```nix
   services.tailscale.enable = true;
   services.resolved.enable = true;
   networking.networkmanager.enable = true;
   networking.networkmanager.dns = "systemd-resolved";
   ```

3. Have Tailscale DNS/MagicDNS enabled in the tailnet.
4. Reboot or restart `tailscaled`.
5. Inspect:

   ```bash
   resolvectl status
   tailscale status
   journalctl -b -u tailscaled.service
   ```

### Expected behaviour

`tailscale0` should be configured in `systemd-resolved` to use the local
Tailscale MagicDNS resolver:

```text
100.100.100.100
fd7a:115c:a1e0::53
```

Tailnet names such as `host.tailnet.ts.net` should resolve successfully.

### Screenshots

## Actual Behavior

`tailscaled` briefly generates the expected MagicDNS resolver configuration,
then rewrites `tailscale0` to use public `ts.net` resolvers:

```text
199.247.155.53
2620:111:8007::53
```

On my network, those resolvers time out, so `resolvectl query
unspecialsnowflake.tail1bf0cc.ts.net` fails/hangs.

Direct query to the local MagicDNS resolver succeeds:

```text
$ dig @100.100.100.100 unspecialsnowflake.tail1bf0cc.ts.net A +short
100.88.105.33
```

Direct query to the rewritten public resolver times out:

```text
$ dig @199.247.155.53 unspecialsnowflake.tail1bf0cc.ts.net A +short
;; communications error to 199.247.155.53#53: timed out
```

### Relevant log output

```console
tailscaled[1997]: Program starting: v1.98.0, Go 1.26.2: []string{"/nix/store/...-tailscale-1.98.0/bin/tailscaled", "--state=/var/lib/tailscale/tailscaled.state", "--socket=/run/tailscale/tailscaled.sock", "--port=41641", "--tun", "tailscale0"}
tailscaled[1997]: dns: Set: {DefaultResolvers:[] Routes:{tail1bf0cc.ts.net.:[] ts.net.:[199.247.155.53 2620:111:8007::53]}+65arpa SearchDomains:[tail1bf0cc.ts.net.] Hosts:7}
tailscaled[1997]: dns: Resolvercfg: {Routes:{ts.net.:[199.247.155.53 2620:111:8007::53]} Hosts:7 LocalDomains:[tail1bf0cc.ts.net.]+65arpa}
tailscaled[1997]: dns: OScfg: {Nameservers:[100.100.100.100 fd7a:115c:a1e0::53] SearchDomains:[tail1bf0cc.ts.net.] MatchDomains:[tail1bf0cc.ts.net. ts.net.]+65arpa}
tailscaled[1997]: dns: Set: {DefaultResolvers:[] Routes:{ts.net.:[199.247.155.53 2620:111:8007::53]} SearchDomains:[tail1bf0cc.ts.net.] Hosts:7}
tailscaled[1997]: dns: Resolvercfg: {Routes:{} Hosts:7 LocalDomains:[]}
tailscaled[1997]: dns: OScfg: {Nameservers:[199.247.155.53 2620:111:8007::53] SearchDomains:[tail1bf0cc.ts.net.] MatchDomains:[ts.net.]}
tailscaled[1997]: health(warnable=dns-forward-failing): error: Tailscale can't reach the configured DNS servers. Internet connectivity may be affected.
```

### Additional context

Upstream references:

- Tailscale changelog: https://tailscale.com/changelog
- Tailscale Linux DNS docs: https://tailscale.com/kb/1188/linux-dns

Local workaround:

```nix
services.tailscale.extraSetFlags = [ "--accept-dns=false" ];
```

Then I manually/declaratively configure `systemd-resolved` for `tailscale0` to
route `~tail1bf0cc.ts.net` and `~ts.net` to:

```text
100.100.100.100
fd7a:115c:a1e0::53
```

That works around the issue, but the better nixpkgs fix should be to update
`tailscale` to upstream `1.98.2` or later, skipping `1.98.1`.

### System metadata

```text
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5-zen1, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`
```

### Notify maintainers

@martinbaillie @06kellyjac @mfrw @philiptaron @pyrox0 @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520715
