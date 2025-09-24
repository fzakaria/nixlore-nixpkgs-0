From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Wed, 24 Sep 2025 14:01:32 +0000
Message-ID: <445120.rc2375913973@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2374046391@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2374046391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2375913973
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
> @@ -0,0 +1,144 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
> +    rm $out/bin/idris2
> +
> +    # The only thing we need from idris2_app is the actual binary
> +    mv $out/bin/idris2_app/idris2${extensions.sharedLibrary} $out/bin/idris2

interesting
