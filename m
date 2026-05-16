From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 14:51:57 +0000
Message-ID: <520713.rc3252966187@nixpkgs.nixlore.dev>
In-Reply-To: <520713.patch.3b405f186e6a@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev> <520713.patch.3b405f186e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#discussion_r3252966187
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
> @@ -59,6 +59,15 @@ buildPythonPackage rec {
>      "zstd"
>    ];
>  
> +  # These feature defaults can enable CPU-specific code during the build:
> +  # most are detected from the build host CPU, while BMI2 defaults to enabled
> +  # on Linux/Darwin. Pin them to keep the output generic and machine-independent.

```suggestion
  # on Linux/Darwin. Pin them to keep the output generic and machine-independent.
  # https://github.com/silx-kit/hdf5plugin/blob/v6.0.0/doc/install.rst#available-options
```
