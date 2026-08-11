From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Tue, 11 Aug 2026 15:28:30 +0000
Message-ID: <547172.rc3759326376@nixpkgs.nixlore.dev>
In-Reply-To: <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev> <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172#discussion_r3759326376
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "yet-another-cloudwatch-exporter";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-3VMNLkzzwJX4ZhLihppjyBZDD/W+z5xLsMkZLUYHOF0=";
> +  };
> +
> +  vendorHash = "sha256-0wHvXiYQGYU89SSOEBxiSC0CLGwOfN2Dzn8WeEBLYFk=";
> +
> +  subPackages = [ "cmd/yace" ];

This has the side-effect of disabling the tests outside the `cmd/yace` dir

I think there's only one dir with `package main` in the project so it's not necessary
