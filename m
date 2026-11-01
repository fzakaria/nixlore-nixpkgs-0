From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: enable Darwin support
Date: Sun, 01 Nov 2026 17:30:33 +0000
Message-ID: <581845.rc4436642471@nixpkgs.nixlore.dev>
In-Reply-To: <581845.patch.8469a792f20b@nixpkgs.nixlore.dev>
References: <581845@nixpkgs.nixlore.dev> <581845.patch.8469a792f20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581845#discussion_r4436642471
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation {
>      zlib
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

Is there any reason we shouldn't just always do this? Also, I see this file doesn't have a shebang at the top, does bash on macos not have the fallback behavior of attempting to run the script from bash if no shebang exists and the kernel can't execute it?
