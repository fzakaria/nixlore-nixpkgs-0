From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 16:27:18 +0000
Message-ID: <512018.rc3118913966@nixpkgs.nixlore.dev>
In-Reply-To: <512018@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3118913966
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
> @@ -8,9 +8,13 @@
> [...]
> +# the target as a same-arch fallback for remote use. The primary remote
> +# lookup goes through the target toplevel's sw/bin (see
> +# Run0Elevator._remote_agent_argv) so cross-arch and mismatched-nixpkgs
> +# deploys work. Falls back to the bare name for standalone
> +# `python -m nixos_rebuild` runs.
>  POLKIT_STDIN_AGENT: Final[str] = (
>      p if not (p := "@polkitStdinAgent@").startswith("@") else "polkit-stdin-agent"
>  )

IMO, I think we can remove this since now we are relying in having `polkit-stdin-agent` being in `PATH`.
