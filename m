From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netlify-cli: 19.0.2 -> 23.9.2
Date: Thu, 23 Oct 2025 18:09:28 +0000
Message-ID: <454891.rc2456549118@nixpkgs.nixlore.dev>
In-Reply-To: <454891.rc2456211992@nixpkgs.nixlore.dev>
References: <454891@nixpkgs.nixlore.dev> <454891.rc2456211992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454891#discussion_r2456549118
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
> @@ -11,16 +11,22 @@
> [...]
>    };
>  
> -  npmDepsHash = "sha256-3C+tTqLJCm48pAbQMiIq2SsHmb4bcCaf3IU/cTeR5BA=";
> +  # Prevent postinstall script from running before package is built
> +  # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
> +  postPatch = ''
> +    touch .git
> +  '';

I don’t see completion related files on current master either:
```
 % find $(nix path-info nixpkgs#netlify-cli) -ls -name node_modules -prune
247869883        0 dr-xr-xr-x    4 root             nixbld                128 Jan  1  1970 /nix/store/0n121a27h2mrydb7spgy9zis5npp14cn-netlify-cli-19.0.2
247869884        0 dr-xr-xr-x    4 root             nixbld                128 Jan  1  1970 /nix/store/0n121a27h2mrydb7spgy9zis5npp14cn-netlify-cli-19.0.2/bin
247869885        8 -r-xr-xr-x    1 root             nixbld                257 Jan  1  1970 /nix/store/0n121a27h2mrydb7spgy9zis5npp14cn-netlify-cli-19.0.2/bin/netlify
247869886        8 -r-xr-xr-x    1 root             nixbld                257 Jan  1  1970 /nix/store/0n121a27h2mrydb7spgy9zis5npp14cn-netlify-cli-19.0.2/bin/ntl
247869887        0 dr-xr-xr-x    3 root             nixbld                 96 Jan  1  1970 /nix/store/0n121a27h2mrydb7spgy9zis5npp14cn-netlify-cli-19.0.2/lib
247869888        0 dr-xr-xr-x    3 root             nixbld                 96 Jan  1  1970 /nix/store/0n121a27h2mrydb7spgy9zis5npp14cn-netlify-cli-19.0.2/lib/node_modules
```
I think we’ll need to investigate this separately.
