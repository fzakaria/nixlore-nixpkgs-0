From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Sun, 23 Nov 2025 01:56:06 +0000
Message-ID: <447426.rc2553700915@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2553700915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -70,31 +91,60 @@ in
> [...]
> +      # Service executed before suspending/hibernating.
> +      pre-sleep = {
> +        description = "Pre-Sleep Actions";
> +        wantedBy = [ "sleep.target" ];
> +        before = [ "sleep.target" ];
> +        script = ''
> +          ${cfg.powerDownCommands}
> +        '';

```suggestion
        script = cfg.powerDownCommands;
```
