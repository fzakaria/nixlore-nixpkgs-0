From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: unnecessarily (?) slows down boot by waiting for network-online
Date: Sat, 14 Nov 2026 05:41:50 +0000
Message-ID: <587975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587975
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

#529035 made tailscaled pull in (with "wants") network-online.target, with the following reasoning:

> tailscaled could start before connectivity was established. With MagicDNS enabled, tailscaled then claims DNS — pointing resolution at 100.100.100.100 — while it can't yet reach the control plane or forward upstream queries, breaking public DNS until it happens to reconnect (which doesn't reliably self-heal, see https://github.com/tailscale/tailscale/issues/4254).

I do not understand this issue and/or have not experienced it, unless it's referring to the MagicDNS bug that was fixed in tailscale 1.98.2 (see https://github.com/tailscale/tailscale/issues/4254#issuecomment-4522533643, ~~the upstream issue used as justification is marked fixed~~ edit: no it isn't, I got two issues / PRs mixed up, it's still open with no further updates after confirmation 1.98.2 fixed it for _some_ users). I've verified that (with the network-online dependency removed again) tailscaled really does start before the network comes up (it logs messages confirming it cannot reach its control plane), but this does not break DNS for me.

Note that (unlike the reporter of #527403) I currently do not use network-manager (I use systemd-networkd and/or iwd). This may be a contributing factor to me not hitting the issue.

I've removed the dependency again locally, but I currently have to resort to `wants = mkForce []` (overriding the entire list value, since as far as I know I cannot remove just the one problematic value from it). This works but does not seem very future-proof: if the module adds other dependencies I do want I'll override those too.

If this PR did work around some unfixed (upstream?) issue I just do not seem to be affected by, would it make sense to make this dependency separately configurable (by adding a setting like `config.services.tailscale.waitForNetworkOnline`)? Or is there a more future-proof way I can already locally drop the dependency I'm overlooking?

(I can send a PR if a simple boolean setting for this is sufficient, or someone sketches out what the interface / behavior should be.)

### Steps to reproduce

- Enable tailscale, preferably on a laptop where the network takes a few seconds to come up
- Run `systemd-analyze critical-chain`, and observe waiting for `network-online.target` took up a considerable chunk of boot time.

### Expected behaviour

tailscaled does not pull in network-online.target, since (as `systemd.special(7)` puts it) only "Units that strictly require a configured network connection" should need this, and as far as I can tell this does not apply to tailscaled.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/587975
