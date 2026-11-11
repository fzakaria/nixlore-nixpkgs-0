From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 11:59:52 +0000
Message-ID: <583926.rc4537594342@nixpkgs.nixlore.dev>
In-Reply-To: <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.patch.9045700344b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4537594342
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -117,6 +118,19 @@ let
> [...]
> +        # C++ only. stl_wrappers #include_next <cstdlib> and others, so that
> +        # directory has to come before libstdc++. The rest of dev/include stays
> +        # after it, or llvm/ and clang/ would be searched ahead of buildInputs.
> +        # sycl/detail/cl.h includes <CL/cl.h>.
> +        prior=$(mktemp)
> +        cat $out/nix-support/libcxx-cxxflags > "$prior"
> +        {
> +          include -cxx-isystem "${self.unwrapped.dev}/include/sycl/stl_wrappers"

(nit) I think the unconditional inclusion here will break older C++ versions that don't support SYCL. Since this compiler is pretty much exclusively used for SYCL I don't think this is a big issue though
