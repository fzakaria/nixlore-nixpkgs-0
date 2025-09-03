From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 12:21:32 +0000
Message-ID: <435928.rc2318796574@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318796574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mariadb-connector-c.dev
> +    omniorb
> +    cppzmq
> +    libjpeg
> +    grpc
> +    protobuf
> +    opentelemetry-cpp
> +  ];

```suggestion
  version = "5.24";
  src = fetchFromGitLab {
    owner = "tango-controls";
    repo = "TangoDatabase";
    rev = "Database-Release-${version}";
    fetchSubmodules = true;
    hash = "sha256-Gxwr45HKiij1spaGvgK+vFwtiBJADqqmHCdFpjaRU7I=";
  };

  nativeBuildInputs = [
    tango-cpp
    cmake
    mariadb-connector-c.dev
    omniorb
    cppzmq
    libjpeg
    grpc
    protobuf
    opentelemetry-cpp
  ];

  buildInputs = [
    mariadb.client
    mariadb-connector-c
  ];
```
There are many libraries in nativeBuildInputs, are they supported to be there?
