From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 11:31:40 +0000
Message-ID: <535649.c5103574775@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5103574775
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt,

Could you please advise on a regression I appear to have hit from this change?

[I enable `services.resolved` under NixOS-WSL to support mDNS,](https://github.com/whitestrake/nixos/blob/ce45a5209018bb76acd990bfe27fb538e1245222/modules/defaults.nix#L36-L43) but I'm not configuring `services.resolved.settings.Resolve.DNS` or `Domains`. WSL supplies its DNS tunnel and search domains through `/etc/resolv.conf`:

```
nameserver 10.255.255.254
search [LAN search domain] [...].ts.net
```

Previously the generated `resolved.conf` omitted `DNS` and `Domains`, allowing systemd-resolved to use the WSL-provided resolver. After updating to a nixpkgs revision containing this change, the generated file now contains:

```
DNS=
Domains=
```

systemd-resolved consequently no longer uses the WSL DNS tunnel and instead falls back to `1.1.1.1`. Resolution through `nss-resolve` therefore fails for Tailscale MagicDNS names, for example, while querying the WSL DNS tunnel directly with `dig` still succeeds.

It looks as though the module can no longer distinguish "left at its default" from "explicitly set to an empty list", so the default values now generate reset directives.

Is this expected behaviour? If so, is there a supported declarative way to continue accepting WSL’s automatically supplied DNS settings?

The alternatives I’ve considered are:
1. Hardcoding the WSL DNS tunnel and search domains, which I’m reluctant to do.
2. Overriding the generated file to omit `DNS=` and `Domains=`, which would work but feels hacky.
3. Returning to `services.avahi.nssmdns4`. I previously abandoned this in favour of `services.resolved` because the WSL DNS tunnel translates `SOA local.` queries to `local.[LAN search domain]`, producing a mismatched response and timeout before Avahi is consulted.

I have since found a possible Avahi workaround, but my hunch is that the inability to leave these resolved settings unspecified may still be worth addressing independently.

I didn't want to open a separate issue off the cuff in case this is just a skill issue on my part and there's something obvious I should be doing differently.

Thanks!
