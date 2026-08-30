From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Sun, 30 Aug 2026 19:31:30 +0000
Message-ID: <548689.rc3890322608@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3890322608
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -312,63 +449,19 @@ in
> [...]
> -    };
> -
> -    services.geoclue2.appConfig.firefox = {
> -      isAllowed = true;
> -      isSystem = false;
> -    };
> +    environment.etc = {
> +      "geoclue/geoclue.conf".source = ini.generate "geoclue.conf" (cfg.settings // cfg.appConfig);

```suggestion
      "geoclue/geoclue.conf".source = ini.generate "geoclue.conf" (cfg.settings // appConfig');
```
