From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Sun, 04 Oct 2026 05:21:47 +0000
Message-ID: <560221.c5976893339@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221#issuecomment-5976893339
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for switching to a warning with an opt-out! I checked 374f9c761a by eval with the configs from my review: `services.dnsmasq` with its defaults next to `dns = "dnsmasq"` gets the new warning, the DHCP-only config gets none, and `checkForDnsmasq = false` turns the warning off.

One request: the `lib.toList (config.services.dnsmasq.settings.port or 53) != [ 0 ]` line comes verbatim from the snippet in my review, which Claude Code wrote, so under the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) the commit needs an `Assisted-by:` trailer. Could you add `Assisted-by: Claude Code (Claude Opus 5.5)` to the commit message? I'll approve once it's in.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
