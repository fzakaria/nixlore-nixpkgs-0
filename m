From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Wed, 15 Jul 2026 03:27:41 +0000
Message-ID: <536538.rc3584261683@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3510265759@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3510265759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3584261683
X-GitHub-Login: ElvishJerricco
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

Eh, I think that's just another case of "use the upstream default", I see no reason to set it explicitly.
