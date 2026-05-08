From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 19:33:46 +0000
Message-ID: <514876.rc3210903135@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3210903135
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    cd BUILD/build
> +  '';
> +
> +  configureScript = "../../configure";
> +

```suggestion

  configurePlatforms = [
    "build"
    "host"
  ];
```

This passes e.g. `--build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu` to the configure script which should help make the build less dependent on the builder CPU. ([Hopefully?](https://github.com/Macaulay2/M2/wiki/Building-M2-from-source-using-Autotools#compiling-for-multiple-machine-architectures))
