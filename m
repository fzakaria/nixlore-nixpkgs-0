From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcp: fix build with cmake4
Date: Sun, 26 Oct 2025 05:28:52 +0000
Message-ID: <454250.rc2463203175@nixpkgs.nixlore.dev>
In-Reply-To: <454250.rc2463140308@nixpkgs.nixlore.dev>
References: <454250@nixpkgs.nixlore.dev> <454250.rc2463140308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454250#discussion_r2463203175
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcp/package.nix b/pkgs/by-name/kc/kcp/package.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
> +  '';

That commit is bumping minimum from 2.8.12, while the package version is at 2.6 though. 
This previous commit bumps from 2.6, but it have other changes in it https://github.com/skywind3000/kcp/commit/6900c9128e4c27251e3025b91094b07cfc7d2239
I gave it a try but it failed.

Any suggestions?
