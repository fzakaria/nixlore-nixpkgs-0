From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add an extraPackages option and drop withManager
Date: Mon, 05 Oct 2026 10:45:47 +0000
Message-ID: <570398.rc4183126484@nixpkgs.nixlore.dev>
In-Reply-To: <570398.patch.bb676db519bc@nixpkgs.nixlore.dev>
References: <570398@nixpkgs.nixlore.dev> <570398.patch.bb676db519bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570398#discussion_r4183126484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -10,6 +10,10 @@ let
>    # By default a StateDirectory is used; anything else needs its own directory and a hole in the unit's mount namespace.
>    isDefaultDataDir = cfg.dataDir == "/var/lib/comfyui";
>  
> +  package = cfg.package.override (oldArgs: {
> +    extraPackages = ps: (oldArgs.extraPackages or (_: [ ]) ps) ++ (cfg.extraPackages ps);

```suggestion
    extraPackages = ps: oldArgs.extraPackages ps ++ cfg.extraPackages ps;
```
