From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Wed, 22 Jul 2026 10:17:47 +0000
Message-ID: <539076.rc3629407231@nixpkgs.nixlore.dev>
In-Reply-To: <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.patch.759c6381853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3629407231
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -254,7 +254,10 @@ let
>                "--dns"
>                data.dnsProvider
>              ]
> -            ++ lib.optionals (!data.dnsPropagationCheck) [ "--dns.propagation-disable-ans" ]
> +            ++ lib.optionals (!data.dnsPropagationCheck) [
> +              "--dns.propagation.wait"

Per lego 5 migration guide [1], `--dns.propagation-disable-ans` was renamed to `--dns.propagation.disable-ans`. Seems better to keep the original behavior, rather than use a different option.

On further Inspection of `--dns.propagation.wait` [2], `0s` is the default value:

> By setting this flag, disables all the propagation checks of the TXT record and uses a wait duration instead. (Default: 0s)

So, in current state of PR. `lego` will still perform active authoritative and recursive checks on the TXT record even if the user specifies `dnsPropagationCheck = false`.

This is confirmed by inspection of upstream code [3].

If you want leverage this option, have to use a value of `1s` or greater to disable the active authoritative and recursive checks to rely on an interval check. And you would have to change `dnsPropagationCheck` option so that it's more ergonomic to the end user (ie, avoid hardcoding `1s` into this module).

* [1] https://go-acme.github.io/lego/migration/cli/index.html
* [2] https://go-acme.github.io/lego/references/ref-flags/index.html#flags-related-to-the-dns-01-challenge
* [3] https://github.com/go-acme/lego/blob/v5.4.1/cmd/internal/root/process_challenges.go#L154-L156
