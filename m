From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 09:42:36 +0000
Message-ID: <523462.rc3294215245@nixpkgs.nixlore.dev>
In-Reply-To: <523462.rc3294196054@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.rc3294196054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294215245
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,127 @@
> [...]
> +      }
> +      {
> +        assertion = lib.all (sched: lib.elem sched schedulers) (lib.attrNames cfg.schedsCfg);
> +        message = "All schedulers in the configuration must be provided by the selected scx package.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ] ++ cfg.schedsPackages;

[scx.rustscheds](https://search.nixos.org/packages?channel=unstable&query=scx#show=scx.rustscheds) includes tools like `scxtop`.
