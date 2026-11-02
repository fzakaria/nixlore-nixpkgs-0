From: "ndossche" <ndossche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: add missing phase hooks
Date: Mon, 02 Nov 2026 10:17:54 +0000
Message-ID: <581941.rc4441180720@nixpkgs.nixlore.dev>
In-Reply-To: <581941.patch.1bd9ffc55d41@nixpkgs.nixlore.dev>
References: <581941@nixpkgs.nixlore.dev> <581941.patch.1bd9ffc55d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581941#discussion_r4441180720
X-GitHub-Login: ndossche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
> @@ -59,10 +59,17 @@ stdenv.mkDerivation (
> [...]
>        ) internalDeps}
>      '';
> -    checkPhase = "NO_INTERACTON=yes make test";
> +
> +    checkPhase = ''
> +      runHook preCheck
> +
> +      NO_INTERACTON=yes make test --show-diff

```suggestion
      NO_INTERACTON=yes make test TESTS="--show-diff"
```
