From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Sun, 22 Feb 2026 21:11:04 +0000
Message-ID: <447426.rc2838512993@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2838512993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -83,42 +98,59 @@ in
> [...]
> +        description = "Post-Boot Actions";
> +        # It's not well defined at what point in the bootup sequence this should run
> +        # we should eventually just remove this.
> +        wantedBy = [ "multi-user.target" ];
> +        restartIfChanged = false;
> +        script = ''
> +          ${cfg.bootCommands}
> +          ${cfg.powerUpCommands}

```suggestion
          ${cfg.powerUpCommands}
          ${cfg.bootCommands}
```
otherwise the description above is wrong.
