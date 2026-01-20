From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add option to retrieve generated config file
Date: Tue, 20 Jan 2026 10:43:44 +0000
Message-ID: <465448.rc2707787323@nixpkgs.nixlore.dev>
In-Reply-To: <465448.patch.21c25b0162c3@nixpkgs.nixlore.dev>
References: <465448@nixpkgs.nixlore.dev> <465448.patch.21c25b0162c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465448#discussion_r2707787323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -609,14 +617,18 @@ in
> [...]
>      ];
>  
> -    services.headscale.settings = lib.mkMerge [
> -      cliConfig
> -      {
> -        listen_addr = lib.mkDefault "${cfg.address}:${toString cfg.port}";
> +    services.headscale = {
> +      inherit configFile;

```suggestion
```
