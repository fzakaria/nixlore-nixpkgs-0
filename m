From: "chrisosaurus" <chrisosaurus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: fix cmake flag, disable c++ api.
Date: Mon, 08 Sep 2025 00:32:46 +0000
Message-ID: <440306.rc2328918949@nixpkgs.nixlore.dev>
In-Reply-To: <440306.rc2324798236@nixpkgs.nixlore.dev>
References: <440306@nixpkgs.nixlore.dev> <440306.rc2324798236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440306#discussion_r2328918949
X-GitHub-Login: chrisosaurus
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

Thanks, fixed.
When I was writing that line I wasn’t happy for the reason you described but I didn’t want to break convention.

I’ve removed my new assert, but kept my update to the comment on the old assert (it was referencing the old configure flag rather than new cmake flag).
