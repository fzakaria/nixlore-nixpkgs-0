From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshutdown: init at 0-unstable-2026-01-11
Date: Sun, 28 Dec 2025 03:45:43 +0000
Message-ID: <471442.rc2649456651@nixpkgs.nixlore.dev>
In-Reply-To: <471442.rc2649393722@nixpkgs.nixlore.dev>
References: <471442@nixpkgs.nixlore.dev> <471442.rc2649393722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471442#discussion_r2649456651
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "A graceful shutdown utility for Hyprland";
> +    homepage = "https://github.com/hyprwm/hyprshutdown";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      mithicspirit
> +    ];
> +    teams = [ lib.teams.hyprland ];
> +    mainProgram = "hyprshutdown";

I'm not personally fond of this since afaik there's nothing making it so the binary that is installed is actually called pname (so, if the pname is overriden, the `mainProgram` will be incorrect). I can see an argument for moving the pname into a variable and using it in both places, but that feels like an unnecessary abstraction.
