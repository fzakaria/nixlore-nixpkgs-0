From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Thu, 09 Oct 2025 13:03:58 +0000
Message-ID: <438725.rc2416729931@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2416729931
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,87 @@
> [...]
> +        description = "Atlantis service";
> +        after = [ "network.target" ];
> +        wants = [ "network.target" ];
> +        restartTriggers = [ cfg.environmentFile ];
> +        serviceConfig = {
> +          User = "atlantis";
> +          Group = "atlantis";
> +          EnvironmentFile = cfg.environmentFile;

This might need to be checked

```suggestion
          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
```
