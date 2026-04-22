From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Wed, 22 Apr 2026 12:09:30 +0000
Message-ID: <512018.rc3123816518@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3123816518
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -49,6 +56,16 @@
> [...]
> +          # gated by the polkit action org.freedesktop.systemd1.manage-units
> +          # with implicit auth `auth_admin`; NixOS's default polkit admin rule
> +          # is `unix-group:wheel`, so bob (in wheel) can authenticate with his
> +          # own password via polkit-stdin-agent.
> +          security.polkit.enable = true;
> +          # Exposes a target-arch agent at <toplevel>/sw/bin so the
> +          # deploying nixos-rebuild can find it after copying the closure.
> +          environment.systemPackages = [ pkgs.polkit-stdin-agent ];

Are we going to recommend users that want to use `--elevate=run0` to add this line to their configuration?

I would strongly prefer us to have some option instead for documentation, maybe in `nixos/modules/installer/tools/tools.nix` we could add a new option like `config.system.tools.nixos-rebuild.enableRun0Elevator` or something.
