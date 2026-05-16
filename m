From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: parametrize cpu features
Date: Sat, 16 May 2026 21:03:10 +0000
Message-ID: <521031.rc3253482117@nixpkgs.nixlore.dev>
In-Reply-To: <521031.patch.5fd9b32603dc@nixpkgs.nixlore.dev>
References: <521031@nixpkgs.nixlore.dev> <521031.patch.5fd9b32603dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521031#discussion_r3253482117
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
> @@ -64,10 +69,10 @@ buildPythonPackage rec {
> [...]
>    # https://github.com/silx-kit/hdf5plugin/blob/v6.0.0/doc/install.rst#available-options
>    env.HDF5PLUGIN_NATIVE = "False";
> -  env.HDF5PLUGIN_SSE2 = "False";
> -  env.HDF5PLUGIN_SSSE3 = "False";
> -  env.HDF5PLUGIN_AVX2 = "False";
> -  env.HDF5PLUGIN_AVX512 = "False";
> +  env.HDF5PLUGIN_SSE2 = if sse2Support then "True" else "False";
> +  env.HDF5PLUGIN_SSSE3 = if sse3Support then "True" else "False";

```suggestion
  env.HDF5PLUGIN_SSSE3 = if ssse3Support then "True" else "False";
```
