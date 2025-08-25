From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lofreq: init at 2.1.5
Date: Mon, 25 Aug 2025 21:52:33 +0000
Message-ID: <436891.rc2299222858@nixpkgs.nixlore.dev>
In-Reply-To: <436891.rc2299162671@nixpkgs.nixlore.dev>
References: <436891@nixpkgs.nixlore.dev> <436891.rc2299162671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436891#discussion_r2299222858
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lofreq/package.nix b/pkgs/by-name/lo/lofreq/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    htslib
> +    python3
> +    zlib
> +  ];
> +
> +  configureFlags = [
> +    # optional -- extremely useful but depending on PyVCF which isn't packaged (yet)

just looked for prior work; turns out we had it already and #232816 removed it, as it used (and still uses) Python 2 and the (removed) 2to3 setuptools feature

short-term: i'll update the comment here to reflect ^
long-term: i suppose somebody would need to update/fork lofreq to switch out pyvcf → [vcfpy](https://vcfpy.readthedocs.io/en/stable/)
