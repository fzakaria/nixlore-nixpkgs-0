From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Thu, 25 Jun 2026 03:53:11 +0000
Message-ID: <512577.rc3471755001@nixpkgs.nixlore.dev>
In-Reply-To: <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3471755001
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
> @@ -102,49 +102,97 @@ let
> [...]
> +            This is necessary since nspawn doesn't support overrides in
> +            `/etc/systemd/nspawn` natively and sometimes a derivation
> +            is needed for configs (e.g. to determine all needed store-paths to bind-mount
> +            into a machine).
> +          '';
> +        };
> +
> +        unit = mkOption {

I don't think this needs an option. More unnecessary options always contribute to config eval being even slower. It can just be a `let` binding. If you just want to be able to build the derivation without building all of `/etc`, you can just build the `config.environment.etc."systemd/nspawn/foo.nspawn".source` attribute.
