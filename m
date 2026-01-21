From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-serve: init declarative Tailscale services module
Date: Wed, 21 Jan 2026 11:32:26 +0000
Message-ID: <482230.rc2712161950@nixpkgs.nixlore.dev>
In-Reply-To: <482230.patch.b463561b2aa1@nixpkgs.nixlore.dev>
References: <482230@nixpkgs.nixlore.dev> <482230.patch.b463561b2aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482230#discussion_r2712161950
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -0,0 +1,151 @@
> [...]
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +      };
> +
> +      enableStrictShellChecks = true;
> +      script = ''
> +        tailscale serve set-config --all ${configFile}
> +      '';


There are ongoing efforts to reduce the amount of `script` attributes in systemd services for simple units. Using `ExecStart` directly allows the user to quickly view the command being run by the service with systemd management tools.
```suggestion
      serviceConfig.ExecStart = "tailscale serve set-config --all ${configFile}";
```
