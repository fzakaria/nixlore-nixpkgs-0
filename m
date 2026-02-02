From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: kombuchaPatches: 80f87fd -> 05927db
Date: Mon, 02 Feb 2026 14:24:22 +0000
Message-ID: <484361.rc2754601589@nixpkgs.nixlore.dev>
In-Reply-To: <484361.patch.200c4b6d8668@nixpkgs.nixlore.dev>
References: <484361@nixpkgs.nixlore.dev> <484361.patch.200c4b6d8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484361#discussion_r2754601589
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -18,25 +18,23 @@
> [...]
> +    rev = "05927db95b427cc5e57856087325806cb20a0124";
> +    hash = "sha256-gyyf/TVKrc6/cGP9fNKr5+qMo7ucg8l/VIklhVP8kLg=";
> +    meta.license = lib.licenses.lgpl21Only;
>    };
>  
>    wine =
> -    (wine64Packages.unstable.override {
> +    (wine64Packages.base.override {

```suggestion
    (wine64Packages.stable.override {
```

I looked into it, `wine64Packages.base` and `wine64Packages.stable` are the same, we can use it instead to make it clearer what version we are using
