From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Fri, 20 Nov 2026 19:42:29 +0000
Message-ID: <589625.rc4646895892@nixpkgs.nixlore.dev>
In-Reply-To: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4646895892
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -426,13 +459,19 @@ in
>        }
>      ];
>  
> -    services.udev.extraRules = nixosRules;

Here you can set 

```nix
services.udev.rules."99-local" = lib.mkMerge [
  nixosRules
  config.services.udev.extraRules
];
```

This has to be done here, at normal priority, and not inside the option default as @TLATER also indicated. Since the default will otherwise always be overridden, instead of contributing to the final content.

You can then set the option default to empty and remove `extraUdevRules` completely.
