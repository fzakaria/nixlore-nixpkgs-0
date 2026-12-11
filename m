From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.6.9 -> 2.6.11
Date: Fri, 11 Dec 2026 11:04:22 +0000
Message-ID: <597534.rc4886779435@nixpkgs.nixlore.dev>
In-Reply-To: <597534.rc4878983348@nixpkgs.nixlore.dev>
References: <597534@nixpkgs.nixlore.dev> <597534.rc4878983348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597534#discussion_r4886779435
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -247,7 +247,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--prefix=$out"
>      "--xc-host=${lib.escapeShellArg bootstrapLisp'}"
>    ]
> -  ++ map (x: "--with-${x}") finalAttrs.enableFeatures
> +  ++ map (x: "--with%-${x}") finalAttrs.enableFeatures

that;s what i reference [here](https://github.com/NixOS/nixpkgs/pull/597534#issuecomment-7456843179). It allows compilation with unknown features.
