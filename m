From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 12:04:45 +0000
Message-ID: <583926.rc4537638370@nixpkgs.nixlore.dev>
In-Reply-To: <583926.rc4537529131@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev> <583926.rc4537529131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#discussion_r4537638370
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

Fair point. Yes in that case we should just ensure it gets the same derivation. I'd say we just thread it through `unwrapped.passthru`
