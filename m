From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Fri, 14 Aug 2026 14:17:40 +0000
Message-ID: <551819.rc3784476944@nixpkgs.nixlore.dev>
In-Reply-To: <551819.patch.19745ce59c15@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.patch.19745ce59c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3784476944
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
> @@ -49,13 +50,25 @@ stdenv.mkDerivation {
>      "dev"
>    ];
>  
> +  postFixup = ''
> +    substituteInPlace $dev/lib/pkgconfig/librtmp.pc \
> +      --replace-fail 'incdir=''${prefix}/include' "incdir=$dev/include" \
> +      --replace-fail 'Version: v2.4' 'Version: ${finalAttrs.version}'

maybe also add `versionCheckHook` if this is known to be wonky? As it stands, i get:
```
/nix/store/kxlam0gp6y77kmh6yhmh2y4i8bri5ms8-rtmpdump-2.6/bin/rtmpdump --help
RTMPDump v2.4
(c) 2010 Andrej Stepanchuk, Howard Chu, The Flvstreamer Team; license: GPL

/nix/store/kxlam0gp6y77kmh6yhmh2y4i8bri5ms8-rtmpdump-2.6/bin/rtmpdump: This program dumps the media content streamed over RTMP.
```

It dumps `argv[0]` into the output, which may be a problem if `versionCheckHook` were to execute from nix store though, because that'd successfully grep the version from the store path. Not sure how to best deal with that.
