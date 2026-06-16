From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Tue, 16 Jun 2026 17:02:39 +0000
Message-ID: <524003.rc3422599944@nixpkgs.nixlore.dev>
In-Reply-To: <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3422599944
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      substituteInPlace source/etc/config.sh/FFTW \
> +        --replace-fail \
> +          'fftw_version=fftw-3.3.10' \
> +          'fftw_version=fftw-system' \
> +        --replace-fail \
> +          'export FFTW_ARCH_PATH=$WM_THIRD_PARTY_DIR/platforms/$WM_ARCH$WM_COMPILER/$fftw_version' \
> +          'export FFTW_ARCH_PATH=${fftwCombined}'
> +

Looks like there are other libraries that could be added. Any reason not to use them?
