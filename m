From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 09:54:08 +0000
Message-ID: <512018.rc3116567677@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3116567677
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

I am trying to understand how does this works exactly. For example, let's say that the remote has `nixos-rebuild` installed but not the latest version, and the local has a newer version, and assuming that for whatever reason the `polkit-stdin-agent` PATHs are different (different versions, different stdenvs, etc), this is not going to work right?
