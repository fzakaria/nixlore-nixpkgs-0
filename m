From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 14:31:33 +0000
Message-ID: <506150.rc3069593757@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3069494328@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3069494328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069593757
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,85 @@
> +{
> +  stdenvNoCC,
> +  fetchurl,
> +  lib,
> +  versionCheckHook,
> +  # must be true for NixOS, optional for other Linux distros
> +  # see `wrapInFHSEnv` for override nuances
> +  fhsEnvFlag ? true,

I rather agree with you. Let's see if I even need to expose a function that is now called `wrapInFHSEnv` instead of this flag (action words suit functions better). If not, I'll roll back easily
