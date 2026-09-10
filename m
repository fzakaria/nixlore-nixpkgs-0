From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 10 Sep 2026 18:11:10 +0000
Message-ID: <539076.rc3982121603@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3629407231@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3629407231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3982121603
X-GitHub-Login: geri1701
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

Good point about keeping the v4 behavior. The linked code applies when lego uses its configuration file. NixOS uses the CLI path. There, `cmd.IsSet(...)` means that an explicit `0s` selects `PropagationWait(0, true)` and skips the active precheck.

The explicit flags match the v4 behavior more closely. In v4, NixOS used `--dns.propagation-disable-ans`, which disabled the authoritative propagation requirement. Recursive propagation was not required by default, and the initial recursive lookup still ran. Because v5 enables both propagation requirements by default, I replaced the wait flag with both disable flags. I also added a test that checks both generated `lego run` commands for these exact flags and verifies that the wait flag is absent.
