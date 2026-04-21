From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 17:37:28 +0000
Message-ID: <512018.rc3119302600@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3116567677@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3116567677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3119302600
X-GitHub-Login: r-vdp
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

I'm still pondering whether we do what we have now, or alternatively we can add a module system option to enable the polkit agent that we can eval, in case it's false and the user does `--elevate=run0`, we bail with an error message telling the user to enable that option if they want to use run0.

Benefit of the second approach is that we don't include this agent in every single nixos profile, also for users that don't use run0. Downside is that users need to manually enable the agent, but that's probably acceptable, one line config and a clear error message.

WDYT?
