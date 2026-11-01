From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:05:16 +0000
Message-ID: <581583.rc4436759067@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.2281dbc95b5d@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.2281dbc95b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436759067
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciftilib/package.nix b/pkgs/by-name/ci/ciftilib/package.nix
> @@ -36,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # error: 'class boost::filesystem::path' has no member named 'normalize', resp.
>    env.NIX_CFLAGS_COMPILE = "-UCIFTILIB_BOOST_NO_FSV3 -UCIFTILIB_BOOST_NO_CANONICAL";
>  
> -  doCheck = true;
> +  # tests fail on darwin due to missing test files

Why are there test files for Linux but not for Darwin? You may want to clarify your comment.
