From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sun, 26 Oct 2025 16:20:03 +0000
Message-ID: <455919.rc2463902578@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2463902578
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -36,23 +48,25 @@ stdenv.mkDerivation rec {
> [...]
>    enableParallelBuilding = true;
>  
>    cmakeFlags = [
> -    "-DSURGE_BUILD_LV2=TRUE"
> -  ];
> +    # Fixes an issue with libsamplerate
> +    # TODO(mrtnvgr): remove on new release
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

I had just written https://github.com/NixOS/nixpkgs/pull/455865
I think your PR is more comprehensive, but maybe you should use the cmake4 fix from mine, since it will automatically fail when an update makes it obsolete, that way the TODO is unneeded and there won't be dead code on the next release.

Also, maybe mention "Tracking: Build Failures with CMake 4 #445447" in the description.

I'll run an automatic nixpkgs-review now.
