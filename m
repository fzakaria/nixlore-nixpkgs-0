From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 20:33:59 +0000
Message-ID: <543239.rc3609145649@nixpkgs.nixlore.dev>
In-Reply-To: <543239.rc3609130119@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.rc3609130119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609145649
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libxml2
> +    libxslt
> +  ];
> +
> +  # use kpsewhich in PATH instead of linking to libkpathsea, which Nixpkgs does not provide
> +  env.KPATHSEA_SKIP_TOOLCHAIN_CHECK = 1;
> +  # requires #![feature(thread_local)]
> +  env.RUSTC_BOOTSTRAP = 1;

> Edit: Sorry, I just remembered that the `lib.getLib *package*` pattern is preferred to `*package*.lib`.

I was thinking that too, I have updated the PR with `getLib`.
