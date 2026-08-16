From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Sun, 16 Aug 2026 15:48:23 +0000
Message-ID: <551819.rc3792145650@nixpkgs.nixlore.dev>
In-Reply-To: <551819.rc3784278691@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.rc3784278691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3792145650
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -51,18 +53,24 @@ stdenv.mkDerivation (finalAttrs: {
>      ./musl.patch
>    ];
> 
> +  # specifies <1.30, but also works with later versions
> +  postPatch = ''
> +    substituteInPlace docs/reference/libnice/meson.build \
> +      --replace-fail '<1.30' '>=1.30'
> +  '';

Good point, didn't think of that. Resolved
