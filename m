From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 12:20:31 +0000
Message-ID: <435928.rc2318794022@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.6aceebd8147a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318794022
X-GitHub-Login: SuperSandro2000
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

```suggestion
stdenv.mkDerivation rec {
  pname = "tango-idl";
  version = "6.0.4";

  src = fetchFromGitLab {
    owner = "tango-controls";
    repo = "tango-idl";
    rev = version;
    hash = "sha256-etXjey4X5mNCHLtu3TyQv0S9uP4BSfZVNN8YDc/fp68=";
  };

  postPatch = ''
    substituteInPlace cmake/tangoidl.pc.cmake \
        --replace-fail '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
  '';

  nativeBuildInputs = [ cmake ];
```
This is likely an upstream issue.
