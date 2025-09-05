From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: fix cmake flag, disable c++ api.
Date: Fri, 05 Sep 2025 11:10:21 +0000
Message-ID: <440306.rc2324798236@nixpkgs.nixlore.dev>
In-Reply-To: <440306.patch.b17f1938a1cd@nixpkgs.nixlore.dev>
References: <440306@nixpkgs.nixlore.dev> <440306.patch.b17f1938a1cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440306#discussion_r2324798236
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -23,8 +23,11 @@
> [...]
>  
>  # cpp and mpi options are mutually exclusive
> -# (--enable-unsupported could be used to force the build)
> +# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
>  assert !cppSupport || !mpiSupport;
> +# cpp and threadsafe are mutually exclusive
> +# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
> +assert !cppSupport || !threadsafe;

```suggestion
```
We do not need that assert here. CMake will complain about it and fail if built with both turned on.
If we keep that assert `-DALLOW_UNSUPPORTED=ON` is not even an option, since we get an evaluation failure,
before we even get to `cmakeConfigPhase`.
(The above cpp/mpi-related assert is old code that we should remove at some point for the same reason).
