From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Wed, 14 Jan 2026 23:10:49 +0000
Message-ID: <463900.rc2692391829@nixpkgs.nixlore.dev>
In-Reply-To: <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2692391829
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -44,6 +45,15 @@ let
> [...]
> +  # Workaround for losing `override` after using `overrideScope`
> +  # https://github.com/NixOS/nixpkgs/issues/447012
> +  overrideLlvmPackagesScope =
> +    llvmPackages: f:
> +    llvmPackages.overrideScope f
> +    // {
> +      override = g: overrideLlvmPackagesScope (llvmPackages.override g) f;
> +    };

Could you try:

```suggestion
  # Workaround for losing `override` after using `overrideScope`
  # https://github.com/NixOS/nixpkgs/issues/447012
  overrideLlvmPackagesScope =
    llvmPackages: f:
    let
      override = args: (llvmPackages.override args).overrideScope f;
    in
    lib.makeOverridable (lib.mirrorFunctionArgs llvmPackages.override override) { };
```

I think this will achieve the same thing but in a more `override`‐native way; I just messed up the arguments last time. If it still doesn’t work, feel free to just merge.
