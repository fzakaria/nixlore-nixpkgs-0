From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Thu, 14 May 2026 18:09:22 +0000
Message-ID: <512577.rc3243341360@nixpkgs.nixlore.dev>
In-Reply-To: <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.patch.bb074711039e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3243341360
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

Hmm, not blocking, but does anybody know why this isn't supported in the first place?
