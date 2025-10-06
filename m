From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagdrc: init at 0.1.1
Date: Mon, 06 Oct 2025 18:22:21 +0000
Message-ID: <443017.rc2407834233@nixpkgs.nixlore.dev>
In-Reply-To: <443017.rc2405676728@nixpkgs.nixlore.dev>
References: <443017@nixpkgs.nixlore.dev> <443017.rc2405676728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443017#discussion_r2407834233
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [

Thanks for the review.
I always assumed that everything the configure phase asks for, is also needed, but clearly, for JUCE based projects, that is not the case.
Turns out, apart from the dependencies you identified, only ``libXcomposite`` was actually needed to build this plugin, and the rest where, presumably, for extra functionality in ``juceaide``.

PS:  How did you find out the ones that the output depends on?
When I run ``ldd`` on the standalone, I get a longer list.
That confused me double:
- How did you know which ones where needed?
- How did the binary find these libs, if I did not provide them in the pkg definition?
```
❯ ldd /nix/store/f7kcj96hmfzvlhdvc9c6vicw2x8l1kry-ctagdrc-0.1.1/bin/CTAGDRC
	linux-vdso.so.1 (0x00007fa4a4cb0000)
	libasound.so.2 => /nix/store/sr98snb2zgnf5q2ss6vjwi0frhgx2v5m-alsa-lib-1.2.14/lib/libasound.so.2 (0x00007fa4a4b89000)
	libfontconfig.so.1 => /nix/store/kld68jc4zmliifsvhq8gwrn85zxr8vr4-fontconfig-2.16.2-lib/lib/libfontconfig.so.1 (0x00007fa4a4b39000)
	libfreetype.so.6 => /nix/store/95gvjj2dq0fn7x95zppnkpbril4djmnn-freetype-2.13.3/lib/libfreetype.so.6 (0x00007fa4a4a61000)
	librt.so.1 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/librt.so.1 (0x00007fa4a4a5c000)
	libdl.so.2 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libdl.so.2 (0x00007fa4a4a57000)
	libpthread.so.0 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libpthread.so.0 (0x00007fa4a4a52000)
	libX11.so.6 => /nix/store/wfna2fx4023769504rjzgn0mz0m6bc0c-libx11-1.8.12/lib/libX11.so.6 (0x00007fa4a4904000)
	libXext.so.6 => /nix/store/vqviqi56cf6wri18bscgxgx45lwb6mgc-libxext-1.3.6/lib/libXext.so.6 (0x00007fa4a48ed000)
	libXcomposite.so.1 => /nix/store/ia7js0riygf22nsxxiw5pwq6yxscz55p-libXcomposite-0.4.6/lib/libXcomposite.so.1 (0x00007fa4a48e8000)
	libXcursor.so.1 => /nix/store/wh144m9n9l6x0ymkijrschjnxdbfvmmc-libxcursor-1.2.3/lib/libXcursor.so.1 (0x00007fa4a48db000)
	libXinerama.so.1 => /nix/store/xczzyjgbid5krg4wqmgk0zfvdinilwkw-libXinerama-1.1.5/lib/libXinerama.so.1 (0x00007fa4a48d6000)
	libXrandr.so.2 => /nix/store/y3f8qyplqlr2dq45brdllmfbmq72881k-libxrandr-1.5.4/lib/libXrandr.so.2 (0x00007fa4a48c9000)
	libXrender.so.1 => /nix/store/z91n482d5j83vwahjbp7ynrsz2hka8js-libxrender-0.9.12/lib/libXrender.so.1 (0x00007fa4a48bb000)
	libXtst.so.6 => /nix/store/ycsmihpja2k7bcw8kw9r3h9x1a2q0gsg-libXtst-1.2.5/lib/libXtst.so.6 (0x00007fa4a48b3000)
	libXdmcp.so.6 => /nix/store/gqy115r3rfasx1i1vq9pvnjyq75q31j9-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007fa4a48ab000)
	libstdc++.so.6 => /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib/libstdc++.so.6 (0x00007fa4a4639000)
	libm.so.6 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libm.so.6 (0x00007fa4a4551000)
	libgcc_s.so.1 => /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007fa4a4521000)
	libc.so.6 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6 (0x00007fa4a4318000)
	/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fa4a4cb2000)
	libz.so.1 => /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib/libz.so.1 (0x00007fa4a42fa000)
	libbz2.so.1 => /nix/store/x1nn5jrx1im7wmmn1xmpjvyf072s5k75-bzip2-1.0.8/lib/libbz2.so.1 (0x00007fa4a42e6000)
	libpng16.so.16 => /nix/store/acdymp33g8mgllql8s80li89fafakjam-libpng-apng-1.6.49/lib/libpng16.so.16 (0x00007fa4a42a8000)
	libbrotlidec.so.1 => /nix/store/scirrfdcp47bhxaaw6n5q9gwlzxd8hcr-brotli-1.1.0-lib/lib/libbrotlidec.so.1 (0x00007fa4a4299000)
	libexpat.so.1 => /nix/store/wdbr9yrvz0vgsii826wlidr48m7rafdf-expat-2.7.1/lib/libexpat.so.1 (0x00007fa4a426b000)
	libxcb.so.1 => /nix/store/3q0df4j93xpcdv69mm8b4ll6rfawkmaf-libxcb-1.17.0/lib/libxcb.so.1 (0x00007fa4a423f000)
	libXfixes.so.3 => /nix/store/wh2rk89l24k7gaqyi75qjjj6m874gikr-libxfixes-6.0.1/lib/libXfixes.so.3 (0x00007fa4a4235000)
	libXi.so.6 => /nix/store/w8q26h5dvhy79fxcsj31iw11sdf09hs6-libXi-1.8.2/lib/libXi.so.6 (0x00007fa4a4221000)
	libbrotlicommon.so.1 => /nix/store/scirrfdcp47bhxaaw6n5q9gwlzxd8hcr-brotli-1.1.0-lib/lib/libbrotlicommon.so.1 (0x00007fa4a41fe000)
	libXau.so.6 => /nix/store/z33vk6wn8gjndbjx5szwadxckchh3p70-libxau-1.0.12/lib/libXau.so.6 (0x00007fa4a41f9000)
```
