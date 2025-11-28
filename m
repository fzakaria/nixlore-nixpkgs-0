From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdread: 6.1.3 -> 7.0.1
Date: Fri, 28 Nov 2025 20:39:21 +0000
Message-ID: <465923.rc2572469845@nixpkgs.nixlore.dev>
In-Reply-To: <465923.patch.9ba29a2fd8c8@nixpkgs.nixlore.dev>
References: <465923@nixpkgs.nixlore.dev> <465923.patch.9ba29a2fd8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465923#discussion_r2572469845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvdread/default.nix b/pkgs/development/libraries/libdvdread/default.nix
> @@ -2,21 +2,32 @@
> [...]
> +    pkg-config
> +  ];
> +
>    buildInputs = [ libdvdcss ];
>  
> -  NIX_LDFLAGS = "-ldvdcss";
> +  mesonFlags = [
> +    "-Dlibdvdcss=enabled"

```suggestion
    (lib.mesonBool "libdvdcss" true)
```
nit
