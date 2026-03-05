From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minimal-bootstrap: Minor improvements
Date: Thu, 05 Mar 2026 07:38:07 +0000
Message-ID: <496543.rc2888225058@nixpkgs.nixlore.dev>
In-Reply-To: <496543.rc2884974602@nixpkgs.nixlore.dev>
References: <496543@nixpkgs.nixlore.dev> <496543.rc2884974602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496543#discussion_r2888225058
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
> @@ -105,10 +100,9 @@ bash.runCommand "${pname}-${version}"
> [...]
>  
> -    # binutils 2.42 has a broken check for TLS storage class, which results
> -    # in the TLS macro begin undefined.
> -    # Let's help it along. We won't need TLS anyway.
> -    export ac_cv_tls=" "
> +    # elf.c with mmap() seems unstable for some reason,
> +    # thankfully only when compiled with tinycc.
> +    export ac_cv_func_mmap_fixed_mapped=no

Thanks for the research. That sounds like a binutils bug.
