From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minimal-bootstrap: Minor improvements
Date: Wed, 04 Mar 2026 17:05:43 +0000
Message-ID: <496543.rc2884995939@nixpkgs.nixlore.dev>
In-Reply-To: <496543.patch.c5bfaab64269@nixpkgs.nixlore.dev>
References: <496543@nixpkgs.nixlore.dev> <496543.patch.c5bfaab64269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496543#discussion_r2884995939
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix
> @@ -60,4 +62,5 @@ bash.runCommand "${pname}-${version}"
>  
>      # Install
>      make install -j $NIX_BUILD_CORES PREFIX=$out
> +    find $out/{bin,lib} -type f -exec strip --strip-debug {} + || true

nit: might be worth a comment on why `|| true` is necessary. I assume it's because strip can fail on non-ELF files?
