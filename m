From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sat, 20 Dec 2025 23:47:22 +0000
Message-ID: <472353.rc2637441257@nixpkgs.nixlore.dev>
In-Reply-To: <472353.r3601373867@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.r3601373867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637441257
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/local/default.nix b/nixos/modules/services/networking/bore/local/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  inherit (types) attrsOf submodule;
> +in
> +{
> +  options = {
> +    services.bore.local = mkOption {
> +      type = attrsOf (submodule {
> +        imports = [ ./options.nix ];
> +      });

A module that _only_ imports another module is pointless. We can simplify to:


```suggestion
      type = attrsOf (submodule ./options.nix);
```
