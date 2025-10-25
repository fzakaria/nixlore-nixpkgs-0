From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 25 Oct 2025 09:02:43 +0000
Message-ID: <445672.rc2462678811@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2462678811
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -541,7 +607,16 @@ let
> [...]
> +        runner =
> +          if (isCross && crossSupport.canCheck) then
> +            (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator)
> +          else
> +            "exec";
> +      in
> +      runner + " " + ''"$@"''
> +    }

(optional)

How about:

```suggestion
    exec ${if (isCross && crossSupport.canCheck) then
      (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator)
    else
      ""} "$@"
```

(not sure what the formatter will do it with it)

This would `exec` in both cases, which might not be bad?
