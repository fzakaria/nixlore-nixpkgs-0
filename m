From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 05 Aug 2026 10:41:55 +0000
Message-ID: <548689.rc3719900072@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3716138670@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3716138670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3719900072
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -312,63 +413,22 @@ in
> [...]
> -        ${toString cfg.staticLongitude}
> -        ${toString cfg.staticAltitude}
> -        ${toString cfg.staticAccuracy}
> +    environment.etc = {
> +      "geoclue/geoclue.conf".text = ''
> +        ${(ini.generate "" cfg.settings).text}
> +        ${(ini.generate "" appConfig').text}
>        '';

They shouldn't overlap, so that is not a problem. I guess we can use this if you still want to keep the same order:

```nix
"geoclue/geoclue.conf".source = pkgs.concatText "geoclue.conf" [  
  (ini.generate "geoclue-settings.conf" cfg.settings)  
  (ini.generate "geoclue-appConfig.conf" appConfig')  
];
```
