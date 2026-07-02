From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Thu, 02 Jul 2026 03:26:04 +0000
Message-ID: <536538.rc3510265759@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3510265759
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

Usually options like these are defined to change their default values or constrain their types, but I think we don't want either of those things here. The defaults written here are the same as the upstream defaults, and we've been trying to get *away* from constraining the type since that ends up incorrectly ruling out new valid values in future systemd versions. I would just remove these. The `mkRenamedOptionModule` pointing at these freeform settings without having a `mkOption` for them still works fine.
