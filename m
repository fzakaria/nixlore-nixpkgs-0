From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 17:48:31 +0000
Message-ID: <508503.rc3074805171@nixpkgs.nixlore.dev>
In-Reply-To: <508503.rc3071895173@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.rc3071895173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3074805171
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -196,6 +196,46 @@ def from_parsed_args_groups(cls, args_groups: dict[str, Namespace]) -> Self:
> [...]
> +    action: Action | None
> +
> +    # Deprecated options
> +    install_grub: bool
> +    use_remote_sudo: bool
> +    no_ssh_tty: bool
> +    fast: bool
> +    no_build_nix: bool

Also, I'm not sure how the `replaced_by` would work when a flag gets deprecated and gets replaced by two new flags.

For instance, when I was thinking about flags for `doas` support in nixos-rebuild, I thought of adding `--privileged=doas --ask-password` (as an equivalent of `--ask-sudo-password` but for `doas`), which would imply that `--ask-sudo-password` would be replaced by `--privileged --ask-password`. So, either the flags are changed and deprecations are always 1:1 or we would need a better replacement for `replaced_by`
