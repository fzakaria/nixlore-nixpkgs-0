From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Tue, 16 Jun 2026 17:25:13 +0000
Message-ID: <524003.rc3422730441@nixpkgs.nixlore.dev>
In-Reply-To: <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.patch.f5686315ecfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3422730441
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    gcc
> +    cmake
> +    gnumake
> +    binutils
> +    flex
> +    gnum4
> +    openmpi.dev
> +  ];

These are in stdenv by default. Using the ones outside of stdenv will not wrap properly. Though I believe they have lower priority on PATH. 
```suggestion
  nativeBuildInputs = [
    cmake
    flex
    gnum4
    openmpi.dev
  ];
```
