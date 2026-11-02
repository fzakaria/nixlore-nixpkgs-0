From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exclude `networking.stevenblack` hosts from auto-complete
Date: Mon, 02 Nov 2026 23:17:09 +0000
Message-ID: <581759.c6590943785@nixpkgs.nixlore.dev>
In-Reply-To: <581759@nixpkgs.nixlore.dev>
References: <581759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581759#issuecomment-6590943785
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that require a big change to how networking.stevenblack is implemented?

Yes but I wouldn't put it there. The module shouldn't enable `dnsmasq` or something similar to implement blocklisting as like you said, that's a lot of hidden switches being turned on that could break existing setups. At that point I'd rather retire the module and document a transition to `services.dnsmasq`.

> The hosts auto-complete is not only used for ssh, but for basically anything to do with hosts, like ping. So doing this with known_hosts would not solve the issue.

Yes this is true. For concerns beyond `ssh` autocomplete this is very relevant.
