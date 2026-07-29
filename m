From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Wed, 29 Jul 2026 16:33:57 +0000
Message-ID: <539283.rc3676266368@nixpkgs.nixlore.dev>
In-Reply-To: <539283.patch.9e7451ebb93e@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev> <539283.patch.9e7451ebb93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#discussion_r3676266368
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = o.nativeBuildInputs ++ [ gcc ];
> +
> +  postFixup = (o.postFixup or "") + ''
> +    find $out/lib -name '*tbb*' -delete
> +
> +    rm $out/lib/libmkl_intel_thread.so
> +    rm $out/lib/libmkl_intel_thread.so.2

This will leave orphaned `.pc`s from the original MKL, right?
