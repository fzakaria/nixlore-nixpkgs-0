From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-09-18, pdfjs: init at 6.3.289, skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Sat, 19 Sep 2026 16:20:09 +0000
Message-ID: <562350.rc4053786457@nixpkgs.nixlore.dev>
In-Reply-To: <562350.patch.19dfffa7e281@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev> <562350.patch.19dfffa7e281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350#discussion_r4053786457
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfjs/package.nix b/pkgs/by-name/pd/pdfjs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/pdfjs
> +    cp -r build web LICENSE $out/share/pdfjs/
> +    runHook postInstall
> +  '';

Let's align with other distros and install it into `share/pdf.js`

* https://pkgs.alpinelinux.org/contents?name=pdfjs&repo=community&branch=edge&arch=x86_64
* https://archlinux.org/packages/extra/any/pdfjs/#pkgfiles
* https://salsa.debian.org/js-team/pdf.js/-/blob/master/debian/pdf.js-common.install?ref_type=heads
