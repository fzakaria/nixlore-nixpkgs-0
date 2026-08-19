From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Wed, 19 Aug 2026 14:04:31 +0000
Message-ID: <543239.rc3813681104@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3813681104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  env.KPATHSEA_SKIP_TOOLCHAIN_CHECK = 1;
> +  # requires #![feature(thread_local)]
> +  env.RUSTC_BOOTSTRAP = 1;
> +
> +  # create the formats after build and check, or cargo does a costly rebuild
> +  # with the formats embedded in the binary
> +  postInstall =
> +    if (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) then

Please swap the if and else so we can omit the not here.
