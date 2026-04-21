From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Tue, 21 Apr 2026 16:28:15 +0000
Message-ID: <512018.rc3118919074@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3118919074
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -45,9 +45,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
> -    # Referenced by absolute store path for `--elevate=run0
> -    # --ask-elevate-password` so it is reachable on remote NixOS targets
> -    # via the nixos-rebuild closure rather than relying on PATH.
> +    # Referenced by absolute store path for local `--elevate=run0
> +    # --ask-elevate-password`. Remote use resolves the agent from the
> +    # target toplevel's sw/bin instead (see Run0Elevator._remote_agent_argv)
> +    # so cross-arch deploys work.

Remove this comment.
