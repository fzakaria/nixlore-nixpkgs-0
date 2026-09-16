From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: allow excluding more packages
Date: Wed, 16 Sep 2026 18:44:14 +0000
Message-ID: <529094.rc4029566585@nixpkgs.nixlore.dev>
In-Reply-To: <529094.rc3371225405@nixpkgs.nixlore.dev>
References: <529094@nixpkgs.nixlore.dev> <529094.rc3371225405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529094#discussion_r4029566585
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -45,7 +45,7 @@ in
>      };
>  
>      environment.plasma6.excludePackages = mkOption {
> -      description = "List of default packages to exclude from the configuration";
> +      description = "List of packages to exclude from the configuration. You can use this to remove some optional parts of Plasma, and also to remove packages automatically added to support other enabled options.";

Maybe:
```suggestion
      description = "List of optional packages to exclude from the configuration, which would normally be installed by default or enabled through NixOS options like 'hardware.bluetooth' or 'services.pipewire'.";
```

Or just:
```suggestion
      description = "List of optional packages to exclude from the configuration, which would normally be installed by default.";
```
