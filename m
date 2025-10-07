From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] animatch: fix build with cmake 4
Date: Tue, 07 Oct 2025 19:54:36 +0000
Message-ID: <449327.rc2411741735@nixpkgs.nixlore.dev>
In-Reply-To: <449327.rc2411698373@nixpkgs.nixlore.dev>
References: <449327@nixpkgs.nixlore.dev> <449327.rc2411698373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449327#discussion_r2411741735
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animatch/package.nix b/pkgs/by-name/an/animatch/package.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-zBV45WMAXtCpPPbDpr04K/a9UtZ4KLP9nUauBlbhrFo=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace libsuperderpy/src/3rdparty/cimgui/CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 3.1)' \
> +      'cmake_minimum_required(VERSION 4.0)'

> Shouldn't this be 3.10? 4.0 seems excessively high of a requirement...

isn't the idea that, if we're fixing this by patching instead of working with upstream (inactive), i should bump this as high as i can so that we aren't doing the same thing once (e.g.) cmake 5 drops compat with cmake 3.x? (maybe `cmake_minimum_required(VERSION 3.1...4.0)` expresses that better).

> There is also a 1.0.3 tag

our animatch is using that tag: this is for a vendored (via git submodule) dependency (libsuperderpy/.../cimgui).
