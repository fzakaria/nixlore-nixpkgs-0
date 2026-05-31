From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.5 -> 10.0.0, nixos/kmscon: RFC42 treatment
Date: Sun, 31 May 2026 10:56:22 +0000
Message-ID: <520693.rc3330084474@nixpkgs.nixlore.dev>
In-Reply-To: <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
References: <520693@nixpkgs.nixlore.dev> <520693.patch.9b9e0a021a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520693#discussion_r3330084474
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -63,50 +85,104 @@ in
> [...]
> +                  config.services.xserver.xkb.variant
> +                else
> +                  null
> +              '';
> +              description = "Set XkbVariant for input devices.";
> +            };
> +          };
> +        };

I think we could remove these options here and instead do something like this in `config` below:

```nix
services.kmscon.config = lib.mkIf cfg.useXkbConfig (
  lib.mapAttrs (_: lib.mkDefault) (
    lib.filterAttrs (_: v: v != "") {
      xkb-layout  = config.services.xserver.xkb.layout;
      xkb-model   = config.services.xserver.xkb.model;
      xkb-options = config.services.xserver.xkb.options;
      xkb-variant = config.services.xserver.xkb.variant;
    }
  )
);
```

Which seems both simpler and shorter.
You can mention in the description of `useXkbConfig` that if it's set to true, then those options are injected into the `config` option.
