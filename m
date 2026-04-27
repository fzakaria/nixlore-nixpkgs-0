From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Mon, 27 Apr 2026 12:19:29 +0000
Message-ID: <512018.rc3147212470@nixpkgs.nixlore.dev>
In-Reply-To: <512018.rc3143869979@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.rc3143869979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3147212470
X-GitHub-Login: r-vdp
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

done
