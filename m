From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:52:50 +0000
Message-ID: <583926.rc4537529131@nixpkgs.nixlore.dev>
In-Reply-To: <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4537529131
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -117,6 +118,19 @@ let
> [...]
> +        cat $out/nix-support/libcxx-cxxflags > "$prior"
> +        {
> +          include -cxx-isystem "${self.unwrapped.dev}/include/sycl/stl_wrappers"
> +          cat "$prior"
> +        } > $out/nix-support/libcxx-cxxflags
> +        rm "$prior"
> +        include -cxx-isystem "${self.unwrapped.dev}/include" >> $out/nix-support/libcxx-cxxflags
> +        include -cxx-isystem "${opencl-headers}/include" >> $out/nix-support/libcxx-cxxflags

I agree with including its own includes here, but I'm not convinced whether we should also be adding `opencl-headers` here. After all, that's just a regular `propagatedBuildInputs` entry and `nix shell` not providing it is expected.

Also, this could cause issues when overriding `opencl-headers`, as it may get different derivations in here and in the build input in `unwrapped.nix`
