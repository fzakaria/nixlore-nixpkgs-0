From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 19 Oct 2025 07:32:31 +0000
Message-ID: <439258.rc2442804752@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2386044570@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2386044570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2442804752
X-GitHub-Login: OPNA2608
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

Also did this for `libffi` and `numactl`.
