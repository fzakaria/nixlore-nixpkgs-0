From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 15:38:41 +0000
Message-ID: <512018.rc3118632782@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3116567677@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3116567677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3118632782
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
> @@ -8,3 +8,9 @@
> [...]
>  # `False` or `!= "false"` if the default is `True`
>  WITH_SHELL_FILES: Final[bool] = "@withShellFiles@" == "true"
> +# Absolute path so the store path is referenced directly on remote hosts
> +# (which have it via the nixos-rebuild closure) instead of relying on PATH.
> +# Falls back to the bare name for standalone `python -m nixos_rebuild` runs.
> +POLKIT_STDIN_AGENT: Final[str] = (
> +    p if not (p := "@polkitStdinAgent@").startswith("@") else "polkit-stdin-agent"
> +)

> Let me know what you think.

Huh... I am not sure how I feel about adding even more things to `config.system.build`, especially for something that only works in a few specific situations (e.g., need `security.polkit.enable = true`). I know at least a few people here that would hate seeing this.

If we are going this way I would prefer us to add `polkit-stdin-agent` to `environment.systemPackages` if `security.polkit.enable = true`, since this is a requirement anyway and just use the `polkit-stdin-agent` from PATH. This seems to me the most straightforward way to do it.

But I still would prefer my suggestion of adding `polkit-stdin-agent` to `nixos-rebuild-ng.passthru.polkit-stdin-agent` and evaluating the path `config.system.build.nixos-rebuild.polkit-stdin-agent` like we do for `reexec`. I think this is the most robust way to do it since it would ensure we always have the correct version of `polkit-stdin-agent` for each host instead of depending in whatever is in `PATH`.
