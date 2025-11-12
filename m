From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Wed, 12 Nov 2025 15:39:34 +0000
Message-ID: <460374.rc2518814574@nixpkgs.nixlore.dev>
In-Reply-To: <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev> <460374.patch.e589bb3c32b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#discussion_r2518814574
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -33,9 +33,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    substituteInPlace src/cpu-template-helper/build.rs \
> +      --replace-warn '"gcc"' "\"$CC\""
> +
> +    # seccompiler has hardcoded "/usr/local/lib" path for libseccomp, which cannot be found for obvious reaons.
> +    # When rustc fails to find a static library at this location, it falls back to dynamic linking and breaks pkgsStatic
> +    # build.
> +    substituteInPlace src/seccompiler/build.rs \
> +          --replace-fail "/usr/local/lib" "${libseccomp.lib}/lib"

Inconsistent indentation. Also I think `--replace-fail` here can be `--replace-warn`, since I assume without this the build should fail anyway?
