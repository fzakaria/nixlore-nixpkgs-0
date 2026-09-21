From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matter-server: migrate to compatibility layer for matterjs-server
Date: Mon, 21 Sep 2026 13:30:41 +0000
Message-ID: <565383.rc4062585503@nixpkgs.nixlore.dev>
In-Reply-To: <565383.patch.1f5ab223105d@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev> <565383.patch.1f5ab223105d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383#discussion_r4062585503
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
> @@ -35,6 +35,12 @@ in
> [...]
>      '';
>  
> +    stateDirectoryName = lib.mkOption {
> +      type = lib.types.str;
> +      default = "matterjs-server";
> +      description = "State directory for configuration data managed by systemd under the state directory root, such as /var/lib.";
> +    };
> +

I like this solution.
Small nits: 
- lib.types.nonEmptyStr makes sense here.
- Also what do you think of marking this option as internal, I don't think it makes sense to expose this functionality for anyone else besides the compat layer.

```suggestion
    stateDirectoryName = lib.mkOption {
      type = lib.types.nonEmptyStr;
      default = "matterjs-server";
      internal = true;
      description = "State directory for configuration data managed by systemd under the state directory root, such as /var/lib.";
    };

```
