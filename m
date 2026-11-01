From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: fix darwin builds and unbreak (1/4)
Date: Sun, 01 Nov 2026 22:29:38 +0000
Message-ID: <581955.rc4437624023@nixpkgs.nixlore.dev>
In-Reply-To: <581955.rc4437480797@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev> <581955.rc4437480797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955#discussion_r4437624023
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciftilib/package.nix b/pkgs/by-name/ci/ciftilib/package.nix
> @@ -36,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # error: 'class boost::filesystem::path' has no member named 'normalize', resp.
>    env.NIX_CFLAGS_COMPILE = "-UCIFTILIB_BOOST_NO_FSV3 -UCIFTILIB_BOOST_NO_CANONICAL";
>  
> -  doCheck = true;
> +  # tests fail on darwin

leaving ciftilib as broken, it doesn't build a dylib.
