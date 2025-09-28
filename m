From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 28 Sep 2025 14:59:01 +0000
Message-ID: <439258.rc2386044570@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2386044570
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,309 @@
> [...]
> +      ]
> +    )
> +
> +    # We have to patch the GMP paths for the ghc-bignum package, for hadrian by
> +    # modifying the package-db directly
> +    + ''
> +      find . -name 'ghc-bignum*.conf' \
> +          -exec sed -e '/^[a-z-]*library-dirs/a \    ${lib.getLib gmpUsed}/lib' -i {} \;

We probably need to do something similar as this for all references to `libffi` since there is no configure script that inserts this (like the bindists). This would save us from the ugly and less robust flags in the settings file.
