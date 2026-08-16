From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:36:59 +0000
Message-ID: <490985.rc3792650947@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.5aa43c8d38fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792650947
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -455,18 +451,12 @@ in
>  
>      services.traefik = {
>        enable = true;
> -      group = "fossorial";
> -      dataDir = "${cfg.dataDir}/config/traefik";
> -      staticConfigOptions = {
> +      localPlugins = [ pkgs.fosrl-badger ];

```suggestion
      localPluginPackages = [ pkgs.fosrl-badger ];
```

I renamed this attribute to distinguish it in my PR
