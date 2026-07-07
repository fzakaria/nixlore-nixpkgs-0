From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 07 Jul 2026 17:40:53 +0000
Message-ID: <536538.rc3538515414@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3510265759@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3510265759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3538515414
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -10,107 +9,94 @@ let
> [...]
> +          default = 10000;
> +          type = lib.types.int;
> +          description = ''
> +            Rate limiting burst limit (number of messages per interval) applied
> +            to all messages generated on the system. See
> +            {manpage}`journald.conf(5)` for further information.
> +          '';
> +        };

Dropped the `RateLimitIntervalSec` and `RateLimitBurst` defaults plus the type constraints. I kept `Storage = persistent` though. We use `create-log-dirs = false`, so journal never gets created, and the upstream `auto` default would fall back to `volatile`. I moved it to a `mkDefault` in `config` rather than a typed `mkOption`.
