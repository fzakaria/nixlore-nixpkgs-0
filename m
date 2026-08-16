From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 20:39:53 +0000
Message-ID: <551819.rc3792770920@nixpkgs.nixlore.dev>
In-Reply-To: <551819.patch.19745ce59c15@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.patch.19745ce59c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792770920
X-GitHub-Login: GrimmTheShrimp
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

This line makes no sense

```suggestion
```
