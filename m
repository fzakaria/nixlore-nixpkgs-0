From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Fri, 14 Nov 2025 15:44:43 +0000
Message-ID: <460374.rc2527955564@nixpkgs.nixlore.dev>
In-Reply-To: <460374.rc2519501811@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.rc2519501811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2527955564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -30,12 +30,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  '';
> 
> -  buildInputs = [ libseccomp ];
> +    substituteInPlace src/cpu-template-helper/build.rs \
> +      --replace-warn '"gcc"' "\"$CC\""
> +
> +    substituteInPlace src/seccompiler/build.rs \
> +      --replace-warn "/usr/local/lib" "${lib.getLib libseccomp}/lib"

> and issue a warning but the package builds

I am afraid no one sees or reads that warning in the log if the build succeeds.

> how strict we want to be about what patches must succeed. 

All of them. Patches are there for a reason and if they silently fail, then updating the package is a bit of a gamble. This falls in the same category as making patches conditional on platforms which should be avoided if easily possible.
