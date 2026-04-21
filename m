From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 10:59:23 +0000
Message-ID: <512018.rc3116929061@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3116567677@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3116567677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3116929061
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

> It should work because this runs after the nix copy step, and the polkit agent is in the runtime closure of nixos-rebuild, so the store path should be on the remote host.

I am not sure this works to be honest because we can also activate a completely different NixOS configuration with `nixos-rebuild` (e.g., `nixos-rebuild switch --target-host something --flake /path/to/my/config`).

Assuming this is happening we would also possibly have a different nixpkgs (e.g., different `flake.lock`, or even different branches, one pinned at stable and another one pinned at unstable for example), so the evaluated path for `polkit-stdin-agent` could still be different from the remote one.

> If we want to prevent that, we should either do a nix eval step to detect that and bail early, or always copy the polkit agent explicitly (but that might have timing issues if a GC is running, so then we'd need a tmp root as well, doable).

Couldn't we just evaluate the path from whatever configuration we are using to get the path instead? Since this is after the `nix-copy-closure`, it should work.
