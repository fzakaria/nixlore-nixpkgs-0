From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail: build from source
Date: Thu, 01 Jan 2026 21:41:57 +0000
Message-ID: <475354.rc2656625905@nixpkgs.nixlore.dev>
In-Reply-To: <475354.patch.4351bb444abc@nixpkgs.nixlore.dev>
References: <475354@nixpkgs.nixlore.dev> <475354.patch.4351bb444abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475354#discussion_r2656625905
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
> @@ -29,20 +30,42 @@
> [...]
> +      done
> +
> +      runHook postInstall
> +    '';
> +  };
> +in
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage {
```

I think the `rec` can go, it's not needed anymore.

And perhaps you could put the `assets` derivation in `passthru`? For example, this is how we're doing it in the immich package: https://github.com/NixOS/nixpkgs/blob/cad22e7d996aea55ecab064e84834289143e44a0/pkgs/by-name/im/immich/package.nix#L267-L294
Otherwise, if we leave it like you've done it, it's not possible to properly override the `src` for this package, as `assets` would be outdated.

If you end up doing this, please use `finalAttrs` for `buildPythonPackage`.
