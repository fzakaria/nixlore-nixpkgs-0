From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:13:16 +0000
Message-ID: <445238.rc2450103642@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450103642
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +{
> +  options = {
> +    services.wanderer = {
> +      enable = mkEnableOption "wanderer";
> +
> +      origin = mkOption {
> +        type = types.str;
> +        default = "https://pathfinder.paki.place";

I don't think it's reasonable to have this default here. I'd much rather the module system throw an error about the option being unset. Maybe use it as an example value instead?

```suggestion
        example = "https://pathfinder.paki.place";
```
