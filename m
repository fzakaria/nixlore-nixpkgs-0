From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sun, 10 May 2026 12:40:59 +0000
Message-ID: <514876.rc3214858573@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3214858573
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,290 @@
> [...]
> +
> +  configureFlags = [
> +    "--disable-download"
> +    "--enable-shared"
> +    "--with-issue=nixos"
> +    "--with-boost-libdir=${boost}/lib"
> +    "--with-system-libs"
> +    "CPPFLAGS=-I${cddlib}/include/cddlib"

```suggestion
    "CPPFLAGS=-I${lib.getDev cddlib}/include/cddlib"
```
I think I said before that this was a nitpick but if `cddlib` ever becomes [a split output package](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) this will break since the headers would be under `cddlib.dev` and not `cddlib.out`.
