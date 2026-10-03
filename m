From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Sat, 03 Oct 2026 14:08:42 +0000
Message-ID: <560221.r5401158220@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221#pullrequestreview-5401158220
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A use case for both was asked for above, so here is one: dnsmasq as a DHCP-only server next to NetworkManager's `dns = "dnsmasq"`. `port = 0` turns off dnsmasq's DNS completely ([dnsmasq(8)](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html): "Setting this to zero completely disables DNS function, leaving only DHCP and/or TFTP."), so the two instances never compete for port 53. This PR rejects that config at eval time.

I tested both setups in a NixOS VM test on nixpkgs e158d9ed9b, where `networkmanager.nix` and `dnsmasq.nix` are identical to current master (this PR only adds the assertion):

| | `services.dnsmasq` defaults | DHCP-only config (below) |
| --- | --- | --- |
| system dnsmasq | owns `0.0.0.0:53` and `[::]:53` | logs "DNS disabled", has no port 53 socket, owns UDP 67 and gave a client a lease |
| NetworkManager's dnsmasq | "failed to create listening socket for 127.0.0.1: Address already in use", 5 times, then NetworkManager backs off | owns `127.0.0.1:53` and `[::1]:53`, and answers DNS queries on `127.0.0.1` |
| eval with this PR | fails the assertion, as intended | fails the assertion |

Both configs evaluate on the PR's parent (c3a6c1e732). So the conflict is real, but only when the system dnsmasq serves DNS. One way to narrow the assertion to that case:
```nix
assertion =
  !(
    cfg.dns == "dnsmasq"
    && config.services.dnsmasq.enable
    && lib.toList (config.services.dnsmasq.settings.port or 53) != [ 0 ]
  );
```
`settings.port` is a list here: the module uses `listsAsDuplicateKeys = true` ([dnsmasq.nix#L24-L27](https://github.com/NixOS/nixpkgs/blob/9932905f2797de1a0220789fe612ab5254213db7/nixos/modules/services/networking/dnsmasq.nix#L24-L27)), so `port = 0` evaluates to `[ 0 ]` and a plain `!= 0` check would always be true. With this change the default setup above still fails the assertion and the DHCP-only setup evaluates (checked by eval on this PR's head, not in the VM). A `warnings` entry instead of an assertion would also avoid blocking it.

Also, the description says "Actually fixes #61230", but #61230 is about `networking.nameservers` with NetworkManager. Which issue did you mean?

The DHCP-only config from the test
```nix
networking.networkmanager.enable = true;
networking.networkmanager.dns = "dnsmasq";
networking.networkmanager.unmanaged = [ "eth1" ];
services.dnsmasq = {
  enable = true;
  resolveLocalQueries = false;
  settings = {
    port = 0;
    interface = "eth1";
    dhcp-range = [ "192.168.1.100,192.168.1.150,1h" ];
  };
};
networking.firewall.allowedUDPPorts = [ 67 ];
```
If you use the snippet, please add an `Assisted-by:` trailer, since Claude Code wrote it.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
