From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Mon, 15 Sep 2025 12:27:30 +0000
Message-ID: <443122.rc2348834910@nixpkgs.nixlore.dev>
In-Reply-To: <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev> <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#discussion_r2348834910
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/build-kernel-module.nix b/pkgs/build-support/kernel/build-kernel-module.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    {
> +      name = "${pname}-${kernel.version}-${version}";
> +      nativeBuildInputs = nativeBuildInputs ++ kernel.moduleBuildDependencies;
> +
> +      meta = args.meta // {
> +        platforms = args.meta.platforms or lib.platforms.linux or [ ];
> +      };

```suggestion
      meta = args.meta // {
        platforms = args.meta.platforms or lib.platforms.linux;
      };
```

Since `lib.platforms.linux` is always there, right?
