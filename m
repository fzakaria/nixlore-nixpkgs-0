From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 02:15:40 +0000
Message-ID: <514876.rc3205821208@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3205821208
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  sourceRoot = "${finalAttrs.src.name}/M2";
> +
> +  patches = [
> +    # fixes /bin/PROGRAM references (should be removed in next release)
> +    ./programs.patch

```suggestion
    (fetchpatch {
      url = "https://github.com/Macaulay2/M2/compare/8e070f0e39437d9c1082fd01cc779dd759a20994...412315953b614167ab63aeff7ca41c43b76f6751.patch";
      hash = "sha256-su4aTe9HvL/CPkYGqMHefVEJ4xpylZjFmmKhJZSVtng=";
    })
```
We can grab your commits from upstream like this.
