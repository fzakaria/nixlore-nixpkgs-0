From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Mon, 03 Aug 2026 12:36:24 +0000
Message-ID: <539283.rc3703898813@nixpkgs.nixlore.dev>
In-Reply-To: <539283.rc3676266368@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev> <539283.rc3676266368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#discussion_r3703898813
X-GitHub-Login: jherland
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

Fixed in the latest push.
