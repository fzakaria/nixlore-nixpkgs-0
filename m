From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 08 Apr 2026 01:26:04 +0000
Message-ID: <504524.rc3048722285@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3048722285
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +      mkdir -p $out/lib $out/include
> +      cp ${sharedLib} libbase91.a $out/lib/
> +      cp base91.h $out/include/
> +      runHook postInstall
> +    '';

Most of this code is not needed: the stdenv generic builder does most of the work by calling `make` and `make install`. One thing that is missing is that `make install` does not install the header file. Ordinarily this would require a patch or a `postInstall = ''cp ... ...''` type thing, but here, since you are also upstream, I can simply ask: can you make `make install` install the header file too? :)

```suggestion
  __structuredAttrs = true;
  strictDeps = true;

  sourceRoot = "${finalAttrs.src.name}/src";
  installFlags = [ "prefix=${placeholder "out"}" ];
```
