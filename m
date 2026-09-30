From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: add setting resolveLocalQueries
Date: Wed, 30 Sep 2026 08:06:31 +0000
Message-ID: <468239.r5363315045@nixpkgs.nixlore.dev>
In-Reply-To: <468239@nixpkgs.nixlore.dev>
References: <468239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468239#pullrequestreview-5363315045
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option works, but dropping `lib.mkDefault` changes what happens when `networking.nameservers` is already set alongside dnscrypt-proxy, including the `networking.nameservers = [ ]` workaround from the description.

`networking.nameservers` evaluated with the current module, with this PR, and with this PR plus the inline suggestion (keeping `mkDefault`). Each was patched onto the module as it is on master; it is byte-identical at e158d9e, where I ran it:

| added to `services.dnscrypt-proxy.enable = true` | current | this PR | PR + suggestion |
|---|---|---|---|
| nothing | `[ "127.0.0.1" ]` | `[ "127.0.0.1" ]` | `[ "127.0.0.1" ]` |
| `networking.nameservers = [ "9.9.9.9" ]` | `[ "9.9.9.9" ]` | `[ "127.0.0.1" "9.9.9.9" ]` | `[ "9.9.9.9" ]` |
| `networking.nameservers = [ ]` | `[ ]` | `[ "127.0.0.1" ]` | `[ ]` |
| `resolveLocalQueries = false` | n/a | `[ ]` | `[ ]` |
| `resolveLocalQueries = false` and `[ "9.9.9.9" ]` | n/a | `[ "9.9.9.9" ]` | `[ "9.9.9.9" ]` |

So as it stands, a config that already overrides the nameservers silently gets 127.0.0.1 back, and only `resolveLocalQueries = false` removes it again. dnsmasq and unbound do merge like this, but here it would change existing configs; with the `mkDefault` kept, the PR only adds the opt-out. To reproduce on the PR branch: `nix-instantiate --eval --strict -E '(import ./nixos { configuration = { services.dnscrypt-proxy.enable = true; networking.nameservers = [ ]; }; }).config.networking.nameservers'` gives `[ "127.0.0.1" ]`, and `[ ]` without the PR.

On my machine systemd-resolved sits in front of dnscrypt-proxy on 127.0.0.1:53 and relies on this default. With the current module, this PR and the suggestion, the system's toplevel .drv is the same and matches the running system, and resolved's global `DNS=` stays `127.0.0.1`.

Nit: "add 127.0.0.1 to /etc/resolv.conf" (the same wording as dnsmasq's option) only holds with resolvconf. With `services.resolved.enable`, the address goes to resolved's global `DNS=`, which defaults to `networking.nameservers`, and /etc/resolv.conf points at the 127.0.0.53 stub. With the suggestion applied, something like "Whether to default {option}`networking.nameservers` to 127.0.0.1; a value set there takes precedence." would fit both cases.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
