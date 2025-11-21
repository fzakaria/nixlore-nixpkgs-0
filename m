From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Fri, 21 Nov 2025 13:17:37 +0000
Message-ID: <456681.rc2549735958@nixpkgs.nixlore.dev>
In-Reply-To: <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev> <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681#discussion_r2549735958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,49 +8,94 @@
> [...]
> +  postPatch = ''
> +    # Fix shebangs in all shell scripts
> +    patchShebangs --build version.sh preflight.sh jj-fzf
> +
> +    # Patch scripts in lib directory
> +    if [ -d lib ]; then
> +      patchShebangs --build lib
> +    fi

```suggestion
    # Patch scripts in lib directory
    patchShebangs --build lib
```
