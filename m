From: "tfausak" <tfausak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cabal-gild: add top-level attribute, add tfausak as maintainer
Date: Mon, 09 Nov 2026 14:40:16 +0000
Message-ID: <579257.rc4513948221@nixpkgs.nixlore.dev>
In-Reply-To: <579257.rc4513423245@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev> <579257.rc4513423245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257#discussion_r4513948221
X-GitHub-Login: tfausak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3549,6 +3549,11 @@ with pkgs;
>  
>    hscolour = haskell.lib.compose.justStaticExecutables haskellPackages.hscolour;
>  
> +  cabal-gild = (haskell.lib.compose.justStaticExecutables haskellPackages.cabal-gild).overrideAttrs {
> +    strictDeps = true;
> +    __structuredAttrs = true;

Initially I did not set these and a CI check failed: https://github.com/NixOS/nixpkgs/actions/runs/40344381531/job/121647515441?pr=579257#step:5:191

```
- Attribute `cabal-gild` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `cabal-gild` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```

Claude suggested:

> The check only flags new packages, which is why existing Haskell tools like hlint get away without these flags.
