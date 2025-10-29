From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Wed, 29 Oct 2025 09:50:46 +0000
Message-ID: <456672.rc2472352408@nixpkgs.nixlore.dev>
In-Reply-To: <456672.patch.eb15c88da1c7@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev> <456672.patch.eb15c88da1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#discussion_r2472352408
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bencher/package.nix b/pkgs/by-name/be/bencher/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "bencher_api"
> +      "bencher_cli"
> +    ];
> +  };
> +
> +  # does dlopen() libfontconfig during tests and at runtime
> +  RUSTFLAGS = lib.optionalString stdenv.targetPlatform.isElf "-C link-arg=-Wl,--add-needed,${fontconfig.lib}/lib/libfontconfig.so";
> +

```suggestion
# The default features include `plus` which has a custom license
buildNoDefaultFeatures = true;

```

I think the `plus` feature makes this non `MIT` / `Apache`

https://github.com/bencherdev/bencher/blob/1d1c45692712dff7540147474ebd116f36b2f0e3/license/LICENSE-PLUS#L28-L35
