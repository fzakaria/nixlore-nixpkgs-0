From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcpayserver-altcoins: 2.4.5 -> 2.4.6
Date: Mon, 26 Oct 2026 17:32:48 +0000
Message-ID: <579290.c6422964533@nixpkgs.nixlore.dev>
In-Reply-To: <579290@nixpkgs.nixlore.dev>
References: <579290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579290#issuecomment-6422964533
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux:
- The v2.4.6 tag commit has a good GPG signature from Nicolas Dorier (`AB4CFA9895ACA0DBE27F6B346618763EF09186FE`), and `nix hash path` of the checkout matches the new `hash` exactly.
- `btcpayserver` and `btcpayserver-altcoins` both build, `btcpayserver --help` runs, and `nix fmt` is clean.


@prusnak :

The title says `btcpayserver-altcoins`, but this PR is the `btcpayserver` bump. `btcpayserver-altcoins` is only `btcpayserver.override { altcoinSupport = true; }`, so both attrs share `pkgs/by-name/bt/btcpayserver/` and the same `passthru.updateScript`. nixpkgs-update runs each attr separately. Upstream released v2.4.6 at 14:25 UTC, and the bot's next run that touched these files was for the `btcpayserver-altcoins` attr ([log](https://nixpkgs-update-logs.nix-community.org/btcpayserver-altcoins/2026-10-26.log)). The `btcpayserver` attr last ran on 2026-10-16, before the release ([log](https://nixpkgs-update-logs.nix-community.org/btcpayserver/2026-10-16.log)), so the PR got the altcoins name. One PR covers both packages.
