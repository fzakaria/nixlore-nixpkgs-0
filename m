From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 20:30:32 +0000
Message-ID: <543239.rc3609140264@nixpkgs.nixlore.dev>
In-Reply-To: <543239.rc3609130119@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.rc3609130119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609140264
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

Linux issue, probably? Well, let's do this unconditionalyl, I see this is fairly common.
