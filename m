From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: Fix cross builds with TCL, and Windows builds
Date: Sat, 15 Aug 2026 19:53:14 +0000
Message-ID: <553056.rc3790136275@nixpkgs.nixlore.dev>
In-Reply-To: <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
References: <553056@nixpkgs.nixlore.dev> <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553056#discussion_r3790136275
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -58,6 +58,40 @@ stdenv.mkDerivation rec {
> [...]
> +    ./separate-build-and-host-tcl.patch
> +  ];
> +
> +  # Upstream seems to have forgotten a `-DBUILD_sqlite` which meant that
> +  # dllexport vs dllimport got messed up in the TCL-linking Windows build.
> +  # Reported in the forum post linked below.
> +  #
> +  # TODO make unconditional (`lib.optionalString` if it is upstreamed in

```suggestion
  # TODO(@Ericson2314): make unconditional (`lib.optionalString` if it is upstreamed in
```

Let's make that easy to find for you ;)
