From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 14 Jul 2026 06:20:26 +0000
Message-ID: <536538.rc3576500828@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3510265759@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3510265759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3576500828
X-GitHub-Login: GrimmTheShrimp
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

This is controlled by [`journal-storage-default`](https://github.com/systemd/systemd/blob/4e67935b77a0eb8e7d954ba37510355691ed1585/meson_options.txt#L155-L156) meson option, which we currently don't set explicitly in our systemd package. It seems to me it does indeed default to `persistent`, though we may want to consider setting that in the systemd package to make sure it stays that way.
