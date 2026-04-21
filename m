From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 15:27:11 +0000
Message-ID: <512018.rc3118562777@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3116567677@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3116567677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3118562777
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

I pushed a fixup commit (so you can easily see the diff) that addresses this.

We now add the polkit agent to the nixos closure together with nixos-rebuild, and then try in order:
1. <new toplevel>/sw/bin/polkit-stdin-agent
2. PATH lookup of polkit-stdin-agent
3. the store path from the host as a final fallback (allows --rollback to a closure that didn't have the agent yet to work if the target is on the same arch, for different arch targets we're out of options)

Let me know what you think.
