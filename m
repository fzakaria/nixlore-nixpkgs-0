From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxr-loader: enable darwin build
Date: Wed, 28 Jan 2026 20:48:16 +0000
Message-ID: <484459.rc2738545326@nixpkgs.nixlore.dev>
In-Reply-To: <484459.rc2734795213@nixpkgs.nixlore.dev>
References: <484459@nixpkgs.nixlore.dev> <484459.rc2734795213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484459#discussion_r2738545326
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
> @@ -45,16 +47,16 @@ stdenv.mkDerivation rec {
>    outputs = [
>      "out"
>      "dev"
> -    "layers"
> -  ];
> +  ]
> +  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "layers";

I'm still trying to work out what's actually going wrong.  For some reason the layers are compiling to .so:

```
Linking CXX shared module ../libXrApiLayer_best_practices_validation.so
```

But the loader is .dylib:

```
Linking CXX shared library libopenxr_loader.dylib
```

And only the loader is installed in $out/lib.

There's a bunch of APPLE stuff in the layer build scripts though, so it seems like someone meant for it to work.
