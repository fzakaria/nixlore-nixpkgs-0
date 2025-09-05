From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: 1.8.1 -> 1.9.0
Date: Fri, 05 Sep 2025 15:49:02 +0000
Message-ID: <440353.rc2325452075@nixpkgs.nixlore.dev>
In-Reply-To: <440353.patch.1641680412b7@nixpkgs.nixlore.dev>
References: <440353@nixpkgs.nixlore.dev> <440353.patch.1641680412b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440353#discussion_r2325452075
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -53,24 +53,27 @@ let
>      src =
>        let
>          baseURL = "https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx";
> +        cudaVersion = "12.0";
> +        cudaMajorVersion = lib.head (lib.splitString "." cudaVersion);

```suggestion
        cudaMajorVersion = cudaPackages.cudaMajorVersion;
        cudaVersion = "${cudaMajorVersion}.0";
```

Maybe add a note that the URL has the version end in `.0` for some reason.
