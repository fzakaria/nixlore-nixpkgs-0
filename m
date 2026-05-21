From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 18:17:39 +0000
Message-ID: <522698.rc3283414256@nixpkgs.nixlore.dev>
In-Reply-To: <522698.rc3283260896@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev> <522698.rc3283260896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#discussion_r3283414256
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ovmf/generic.nix b/pkgs/applications/virtualization/ovmf/generic.nix
> @@ -1,83 +1,86 @@
> [...]
> -  inherit (platformSpecific.${cpuName}) msVarsArgs;
> -
> -  version = lib.getVersion edk2;
> -
> +  msVarsArgs = msVarsArgsByCpu.${cpuName} or null;
> +  # Whether to create an nvram variables template
> +  # which includes the MSFT secure boot keys
> +  msVarsTemplate = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64;

No, you're not missing anything, and a good example why this is still draft. :)

I've clarified it to now be `msVarsSupport` which is more consistent naming.

That should let you disable as desired.
