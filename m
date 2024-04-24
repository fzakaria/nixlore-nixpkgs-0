From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 22:05:15 +0000
Message-ID: <306159.rc1578571068@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575949312@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575949312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1578571068
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/swhkd.nix b/nixos/modules/services/wayland/swhkd.nix
> @@ -0,0 +1,28 @@
> [...]
> +      default = "";
> +      description = "contents of the system-wide swhkdrc file";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages =
> +      [ cfg.package.bin cfg.package.out ] ++ optional cfg.installManpages cfg.package.man;

this is incorrect, `out` is not in `meta.outputsToInstall`.
