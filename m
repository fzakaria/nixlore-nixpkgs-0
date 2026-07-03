From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Fri, 03 Jul 2026 17:57:58 +0000
Message-ID: <512577.rc3521308132@nixpkgs.nixlore.dev>
In-Reply-To: <512577.rc3471804378@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.rc3471804378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3521308132
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
> @@ -102,49 +102,97 @@ let
> [...]
> +          description = ''
> +            Extra config for an nspawn-unit that is generated via `nix-build`.
> +            This is necessary since nspawn doesn't support overrides in
> +            `/etc/systemd/nspawn` natively and sometimes a derivation
> +            is needed for configs (e.g. to determine all needed store-paths to bind-mount
> +            into a machine).
> +          '';
> +        };

Was this from my ~5ish-year-old nspawn branch? If so, is the use-case of bind-mounting individual paths even relevant n your PR?

If yes, perhaps send an issue upstream asking if there's a reason to not reuse the structure from other config-files.
Might be an option trying to get this in upstream then.
