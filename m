From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Mon, 27 Oct 2025 09:23:47 +0000
Message-ID: <447832.rc2464942253@nixpkgs.nixlore.dev>
In-Reply-To: <447832.patch.3106949fd710@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev> <447832.patch.3106949fd710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#discussion_r2464942253
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -31,6 +31,11 @@ merging is handled.
>  :   A path that is contained in the Nix store. This can be a top-level store
>      path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
>  
> +`types.externalPath`
> +
> +:   A path that is not contained in the Nix store. Typical use cases are:
> +    secrets, password or any other external file.
> +

I think to prevent accidental missuses we need to add a critical warning.
Users secrets could still end-up in the store. This type doesn't give you full protection. Only a narrow guarantee on the exact option-value that this type references.

I would add a warning like this:

```suggestion
::: {.warning}
This type only validates that the path is not *currently* in the Nix store.
It does NOT prevent the value from being copied to the store later when:
- Referenced in a derivation
- Used in certain path operations (e.g., `${path}` interpolation)
- Passed to functions that copy to the store

Users must still be careful about how they reference these paths.
:::
```
