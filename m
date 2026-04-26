From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Sun, 26 Apr 2026 17:35:58 +0000
Message-ID: <512018.rc3143869979@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3143869979
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -49,6 +51,16 @@
> [...]
>            users.users.bob.extraGroups = [ "wheel" ];
>  
> +          # Needed for --elevate=run0. systemd-run's StartTransientUnit is
> +          # gated by the polkit action org.freedesktop.systemd1.manage-units
> +          # with implicit auth `auth_admin`; NixOS's default polkit admin rule
> +          # is `unix-group:wheel`, so bob (in wheel) can authenticate with his
> +          # own password via polkit-stdin-agent.
> +          security.polkit.enable = true;

Now that this is set by `system.tools.nixos-rebuild.enableRun0Elevation`, we can remove this line.
