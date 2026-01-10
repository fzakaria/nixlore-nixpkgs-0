From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-01-03
Date: Sat, 10 Jan 2026 16:10:12 +0000
Message-ID: <478748.rc2678785665@nixpkgs.nixlore.dev>
In-Reply-To: <478748.patch.f0b0fde051e1@nixpkgs.nixlore.dev>
References: <478748@nixpkgs.nixlore.dev> <478748.patch.f0b0fde051e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478748#discussion_r2678785665
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -6,23 +6,33 @@
> [...]
>    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> 
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    pushd $cargoDepsCopy/libyang4-sys-*
> +    patch -p1 < ${./libyang4-sys.patch}
> +    substituteInPlace build.rs \
> +      --replace-fail @pcre2inc@ "${lib.getInclude pcre2}" \
> +      --replace-fail @pcre2lib@ "${lib.getLib pcre2}/lib/libpcre2-8${stdenv.hostPlatform.extensions.sharedLibrary}"

```suggestion
    patch -p1 < ${
      replaceVars ./libyang4-sys.patch {
        pcre2inc = lib.getInclude pcre2;
        pcre2lib = "${lib.getLib pcre2}/lib/libpcre2-8${stdenv.hostPlatform.extensions.sharedLibrary}";
      }
    }
```
