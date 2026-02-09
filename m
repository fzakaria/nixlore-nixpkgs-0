From: "MetehanYurtseven" <MetehanYurtseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 09 Feb 2026 14:03:36 +0000
Message-ID: <480836.rc2782825716@nixpkgs.nixlore.dev>
In-Reply-To: <480836.rc2777543361@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.rc2777543361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2782825716
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "hyprvoice";
> +    rev = "v${version}";
> +    hash = "sha256-mQZ06Go0p9ZeXci6bJCwCiJCkQkcmIcBp2UDb4y33to=";
> +  };
> +
> +  vendorHash = "sha256-qYZGccprn+pRbpVeO1qzSOb8yz/j/jdzPMxFyIB9BNA=";
> +
> +  doCheck = false;

I removed the doCheck option and added env.CI = "true"; instead, since the upstream project checks this variable when necessary. This makes the configuration more resilient to future changes in the unit tests.
