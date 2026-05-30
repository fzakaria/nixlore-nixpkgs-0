From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sat, 30 May 2026 18:49:15 +0000
Message-ID: <520693.rc3329154515@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3329154515
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -124,30 +130,45 @@ in
>          assertion = gettyCfg.loginOptions == null;
>          message = "services.getty.loginOptions is not supported when services.kmscon is enabled.";
>        }
> +      {
> +        assertion = cfg.config.font-name or false -> config.fonts.fontconfig.enable;

```suggestion
        assertion = (cfg.config ? font-name) -> config.fonts.fontconfig.enable;
```
