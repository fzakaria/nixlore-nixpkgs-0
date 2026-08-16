From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 21:27:52 +0000
Message-ID: <551819.rc3792860809@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3792770920@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3792770920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792860809
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
> @@ -44,18 +58,38 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
> +  # incdir hardcoded to ${prefix}/include, but we move includes to -dev
> +  # pkg-config version field is specified without "v" prefix
> +  postFixup = ''
> +    substituteInPlace $dev/lib/pkgconfig/librtmp.pc \
> +      --replace-fail 'incdir=''${prefix}/include' "incdir=$dev/include" \
> +      --replace-fail 'Version: v${finalAttrs.version}' 'Version: ${finalAttrs.version}'

Note the missing v prefix in the substituted version, it's explained above: `# pkg-config version field is specified without "v" prefix`
In other words, if we drop that then the pkg-config version check would fail.
