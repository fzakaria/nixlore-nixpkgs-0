From: "jacobmichels" <jacobmichels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: tailscaled network-online ordering is ineffective, combined with MagicDNS can break DNS
Date: Wed, 03 Jun 2026 04:30:12 +0000
Message-ID: <527403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527403
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: I have used an LLM to help me understand the issue, write a descriptive report and propose a fix. I have thoroughly reviewed all of its output and attest to its accuracy to the best of my ability. 

### Nixpkgs version

- Stable (26.05)

### Describe the bug

tailscaled is not effectively ordered after the network is online, so on boot it can start before connectivity is established. This race exists regardless of DNS settings, but when MagicDNS is enabled it becomes a visible failure: on start tailscaled claims DNS — rewriting /etc/resolv.conf or programming systemd-resolved to point at MagicDNS (100.100.100.100) — but with no route yet it can't reach the control plane or forward upstream queries. Public DNS then stays dead until tailscaled happens to reconnect, and it doesn't reliably self-heal (tailscale/tailscale#4254). With MagicDNS disabled the same early start is harmless.

### Steps to reproduce

1. On a host using NetworkManager (networking.networkmanager.enable = true), set services.tailscale.enable = true and bring the node up with MagicDNS enabled in the tailnet.
2. Ensure no other unit on the system pulls network-online.target into the boot transaction.
3. Reboot, ideally on an uplink that is slow to obtain a DHCP lease. (I don't know how to simulate this, sorry)
4. Observe that tailscaled starts before connectivity is established (it orders only after NetworkManager.service, not after the network is online), takes over DNS pointing at 100.100.100.100, and public name resolution fails.

### Expected behaviour

tailscaled should not claim DNS until the network is actually online, so MagicDNS only takes over once it can forward queries. The module should establish an effective ordering against network-online.target regardless of networking backend.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Root cause is a missing wants on the module's ordering edge. The module adds, for NetworkManager only:

```
  after = lib.mkIf (config.networking.networkmanager.enable) [ "NetworkManager-wait-online.service" ];
```

  This is `after` without `wants`. A systemd `After=` edge only takes effect if the named unit is part of the same boot transaction, and it isn't here:

  - `tailscaled.service` → `WantedBy=multi-user.target`
  - `NetworkManager-wait-online.service` → `WantedBy=network-online.target`
  - `multi-user.target` does not pull in `network-online.target`; per systemd, that target is only reached if a unit explicitly wants it.

  So unless something else requests network-online.target, the wait-online unit is never ordered into tailscaled's startup and the `After=` is inert. tailscaled then starts right after `NetworkManager.service` (from the upstream unit's `After=network-pre.target NetworkManager.service systemd-resolved.service`), before connectivity — the race. Non-NetworkManager backends (networkd, dhcpcd, static) get no online edge at all.

  Workaround that fixes it (the wants is the operative line — it pulls the barrier into tailscaled's transaction):

```
  systemd.services.tailscaled = {
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
  };
```

  Proposed fix: have the module order tailscaled against `network-online.target` with both `wants` and `after`, instead of the after-only edge on `NetworkManager-wait-online.service`. `network-online.target` is backend-agnostic (covers NetworkManager, networkd, dhcpcd) and fixes the unguarded non-NM case too. 

LLM's secondary caveat that I don't know enough to verify, flagging as maybe it's useful for someone more knowledgeable than me: NixOS's NetworkManager-wait-online runs nm-online -s, which releases at NM "startup complete" (autoconnect attempted) rather than true connectivity, so it can still slip through on slow links.

  Related:
  - #160925 — sshd races binding to tailscale addresses (sibling ordering race)
  - #247377 — Problems with tailscale and MagicDNS
  - #180175 — context for the NetworkManager-wait-online edge added in 0d822cc, which targeted a rebuild hang, not this race
  - upstream tailscale/tailscale#4254

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/577kjzff3nrdfarj3jdk6haznqscss02-source`

### Notify maintainers

@martinbaillie @mfrw 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527403
