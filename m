From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 20:19:07 +0000
Message-ID: <432957.rc2411798203@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410599625@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410599625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2411798203
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,157 @@ let
> [...]
> +        meta ? null,
> +      }@args:
> +      let
> +        compatArgs = getOptionalAttrs [
> +          "nativeBuildInputs"
> +          "buildInputs"
> +          "meta"
> +        ] args;

That makes sense. Both `meta` and `passthru` are special and not passing down to `builtins.derivation`. For that we could merge them, while giving prioritizing the ones specified directly.

Not sure about `postBuild`, though. It behaves quite different from the `runHook postBuild` in the generic `buildPhase()`. I would say that the current `eval "$postBuild"` is `buildEnv`-specific.
