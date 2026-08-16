From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 15:50:58 +0000
Message-ID: <551819.rc3792150519@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784476944@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784476944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792150519
X-GitHub-Login: hesiod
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

Good point, I set up versionCheckHook. In the process, I found quite a few other instances where upstream forgot to update the version. I went ahead and patched all of them out.
I think `versionCheckHook` should handle the store path aspect just fine, or rather: in my testing versionCheckHook yelled loudly until I fixed the version mentioned in the output of `rtmpdump --help`.
