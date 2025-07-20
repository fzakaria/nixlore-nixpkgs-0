From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scraparr: Init at 2.2.2
Date: Sun, 20 Jul 2025 18:07:59 +0000
Message-ID: <426115.rc2217905901@nixpkgs.nixlore.dev>
In-Reply-To: <426115.patch.9de34a798e8b@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev> <426115.patch.9de34a798e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115#discussion_r2217905901
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scraparr/package.nix b/pkgs/by-name/sc/scraparr/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    import scraparr.scraparr
> +    EOF
> +
> +    chmod +x $out/bin/scraparr
> +
> +    wrapProgram $out/bin/scraparr \
> +      --prefix PATH : "${lib.makeBinPath dependencies}" \
> +      --prefix PYTHONPATH : "$out/${python3.sitePackages}"

Using the patch from the PR created by @mweinelt would be the recommended way to do this, but for the record, here's some info on packaging python packages:

You don't need to do `cp -r ./src/scraparr $out/lib/${pname}/` because the `scraparr` modules is already installed into `$out/lib/python3.13/site-packages/` automatically.

Also, you don't need to add to `PATH` and `PYTHONPATH` because the python scripts in `$out/bin` are automatically wrapped in a way where `PYTHONPATH` is set up correctly (the PATH is also populated automatically from dependencies, but I don't know if you actually need this here).
