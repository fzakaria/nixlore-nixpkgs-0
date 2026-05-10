From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sun, 10 May 2026 13:57:39 +0000
Message-ID: <514876.rc3214954824@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3214954824
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,290 @@
> [...]
> +  preBuild = lib.optionalString downloadDocs ''
> +    ln -s ${finalAttrs.docs} ../tarfiles/${finalAttrs.docs.name}
> +    make -C libraries all-in-Macaulay2-docs
> +  '';
> +
> +  buildFlags = lib.optionals downloadDocs [
> +    #"CheckDocumentation=false"
> +    "MakeDocumentation=false"

I'm happy if you want to keep this and the `make -C libraries all-in-Macaulay2-docs` line above it, but if you do then you should remove `--enable-download`, `--enable-documentation=download`, `WGET=yes` from `configureFlags`.
