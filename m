From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urserver: add support for aarch64-linux
Date: Thu, 30 Oct 2025 12:28:27 +0000
Message-ID: <453843.rc2477916077@nixpkgs.nixlore.dev>
In-Reply-To: <453843.patch.5a79f395bb3b@nixpkgs.nixlore.dev>
References: <453843@nixpkgs.nixlore.dev> <453843.patch.5a79f395bb3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453843#discussion_r2477916077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
> @@ -9,15 +9,26 @@
> [...]
> +        "aarch64-linux" = {
> +          url = "https://www.unifiedremote.com/static/builds/server/linux-arm64/${builtins.elemAt (builtins.splitVersion finalAttrs.version) 3}/urserver-${finalAttrs.version}.tar.gz";
> +          hash = "sha256-GmYekCGb64GdFdABEJl9CgqycnsBX95W9/b0xZJntEs=";
> +        };
> +      };
> +    in
> +    fetchurl {
> +      inherit (sources."${stdenv.hostPlatform.system}") url hash;

We should add an or throw here to not have a syntax error on unsupported platforms.
