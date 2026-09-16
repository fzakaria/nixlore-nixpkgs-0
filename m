From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Wed, 16 Sep 2026 21:47:18 +0000
Message-ID: <526315.rc4031082737@nixpkgs.nixlore.dev>
In-Reply-To: <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev> <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#discussion_r4031082737
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/onlyoffice.nix b/nixos/modules/programs/onlyoffice.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  config =
> +    let
> +      package = cfg.package.override {
> +        extraFontPackages =
> +          if cfg.extraFontPackages == [ ] then config.fonts.packages else cfg.extraFontPackages;
> +      };

With the above, we can use the config's value without checking if the user changed the default:
```suggestion
      package = cfg.package.override {
        inherit (cfg) extraFontPackages;
      };
```

This also allows using the package with an empty `extraFontPackages` list.
