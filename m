From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 17 Apr 2026 20:20:05 +0000
Message-ID: <506150.rc3103044936@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3102706982@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3102706982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3103044936
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  versionCheckHook,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mpm";
> +  version = "2026.3";
> +
> +  passthru.supportedPlatforms = {

I took into account the community's comments about the proper use of `finalAttrs`. This attribute should be overridable, as well as the version, so users can substitute the hash. Hence, I cannot keep it in the binding
