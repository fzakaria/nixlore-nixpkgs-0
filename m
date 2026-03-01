From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: init at 0.8.2-unstable-2026-02-25
Date: Sun, 01 Mar 2026 17:31:51 +0000
Message-ID: <494173.rc2869526065@nixpkgs.nixlore.dev>
In-Reply-To: <494173.patch.982fdfe48eb5@nixpkgs.nixlore.dev>
References: <494173@nixpkgs.nixlore.dev> <494173.patch.982fdfe48eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494173#discussion_r2869526065
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  version = "0-unstable-2026-02-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "openXC7";
> +    repo = "nextpnr-xilinx";
> +    rev = "72d8217b80cafed22cbac1253a2f23ca1ee10806";
> +    hash = "sha256-W4U+hw4wo3GR3fbtwZ+LH+E61U8PEFoW7uAE4bJUqdg=";
> +    fetchSubmodules = true;

It seems one of the submodules is `prjxray-db`, which comes in at ~620MiB. 
Is it possible to devendor it with a separate fetchFromGithub? If we can make it so `$out/share/external/prjxray-db` is a symlink to that devendored derivation, then we would avoid a lot of duplicate data in the cache. _(this only applies if the build does not mutate the db)_
