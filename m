From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 22:48:53 +0000
Message-ID: <514876.rc3211752906@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3211752906
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/M2";
> +
> +  patches = [
> +    # fixes /bin/PROGRAM references (should be removed in next release)
> +    ./programs.patch
> +    # remove packages that don't work with Nix (any package tied to ForeignFunctions.m2)
> +    ./packages.patch

```suggestion
```
I don't think we need to be so drastic. `ForeignFunctions.m2` should work fine as long as `LD_LIBRARY_PATH` gets tweaked. We can do this in the `wrapProgram` step.
