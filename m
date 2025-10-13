From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Mon, 13 Oct 2025 18:04:24 +0000
Message-ID: <435928.rc2426999971@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.a8232d04bb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2426999971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    protobuf
> +    zeromq
> +  ];
> +
> +  postPatch = ''
> +    # https://github.com/NixOS/nixpkgs/issues/144170
> +    substituteInPlace tango.pc.cmake \
> +        --replace-fail '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@

This is an upstream issue which should be fixed there ultimately.
