From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Thu, 10 Sep 2026 15:24:46 +0000
Message-ID: <552347.rc3980688535@nixpkgs.nixlore.dev>
In-Reply-To: <552347.rc3898037284@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.rc3898037284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3980688535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -8,6 +8,10 @@
>    openssl,
>    nodejs,
>    nix-update-script,
> +  withSync ? true,
> +  withServer ? true,
> +  withImport ? true,
> +  withLSP ? true,

> It adds many dependencies and compile time

buildInputs stays the same, no extra libraries required.

> But because we have to specify those flags manually anyway we were thinking it makes sense to have them as arguments in order to let people potentially disable them if they want to build a smaller cook-cli for things like CI pipelines.

No, it does not. They are almost never tested individually and someone wanting a really tiny binary can overrideAttrs buildFeatures to what they need.

We want to have this package cached on cache.nixos.org and then a few MBs do not make a difference and compile time is also not super important. That only matters most if it takes hours or everyone must compile something on their own.
