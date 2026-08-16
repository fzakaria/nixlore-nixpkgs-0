From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 20:36:26 +0000
Message-ID: <551819.rc3792764501@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784476944@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784476944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792764501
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

Nice work! Upstreaming these patches (and ideally moving version bump to a central location) may make sense, but i won't block this PR on that. Thanks!
