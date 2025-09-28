From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 28 Sep 2025 14:52:27 +0000
Message-ID: <439258.rc2386028968@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2386028968
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,309 @@
> [...]
> +      # Rename needed libraries and binaries, fix interpreter
> +      lib.optionalString stdenv.hostPlatform.isLinux ''
> +        find . -type f -executable -exec patchelf \
> +            --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
> +      '';
> +
> +  # GHC has a patched config.sub and bindists' platforms should always work
> +  #dontUpdateAutotoolsGnuConfigScripts = true;

Why is this commented out?
