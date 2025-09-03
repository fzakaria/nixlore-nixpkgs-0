From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 13:24:44 +0000
Message-ID: <435928.rc2318974928@nixpkgs.nixlore.dev>
In-Reply-To: <435928.rc2318794022@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.rc2318794022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318974928
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-idl/package.nix b/pkgs/by-name/ta/tango-idl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-etXjey4X5mNCHLtu3TyQv0S9uP4BSfZVNN8YDc/fp68=";
> +  };
> +  nativeBuildInputs = [ cmake ];
> +  postPatch = ''
> +    # https://github.com/NixOS/nixpkgs/issues/144170
> +    substituteInPlace cmake/tangoidl.pc.cmake \
> +        --replace-warn '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
> +  '';

I'd still prefer to keep the comment to point the reader to more information about the issue.
