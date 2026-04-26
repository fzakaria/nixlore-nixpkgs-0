From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Sun, 26 Apr 2026 17:41:58 +0000
Message-ID: <512018.rc3143877319@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3143877319
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
> @@ -0,0 +1,472 @@
> [...]
> +    module. May raise :class:`ElevateError` (e.g. when *elevator* is
> +    :data:`NO_ELEVATOR`); the CLI's top-level handler turns that into an
> +    error message.
> +    """
> +    if not ask:
> +        return elevator
> +    password = getpass.getpass(f"[{elevator.name}] password for {host_label}: ")
> +    return elevator.with_password(password)

I think this can all be move to the suggested Elevator enum before.
