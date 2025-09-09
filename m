From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Tue, 09 Sep 2025 17:38:09 +0000
Message-ID: <441378.rc2334325965@nixpkgs.nixlore.dev>
In-Reply-To: <441378.rc2332552566@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev> <441378.rc2332552566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#discussion_r2334325965
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitro/package.nix b/pkgs/by-name/ni/nitro/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "out"
> +    "man"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  # Compile with size optimisations for minimal targets
> +  buildFlags = lib.optionalString stdenv.hostPlatform.isStatic "tiny";

Yes.

```make
tiny:
        $(MAKE) all CFLAGS="-Os -Wl,--gc-sections -fno-stack-protector \
                -fno-stack-clash-protection -fno-asynchronous-unwind-tables" \
                LDFLAGS="-static"
```

As you can see, it automatically enables static linking, which is why I set it based on if stdenv is static. I initially made it an optional override, but there was already a package named `tiny` that `callPackage` was including, so I changed it to this.
