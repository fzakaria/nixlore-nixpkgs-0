From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Sun, 28 Sep 2025 00:43:10 +0000
Message-ID: <444436.rc2384407063@nixpkgs.nixlore.dev>
In-Reply-To: <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev> <444436.patch.c01ef4f2b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#discussion_r2384407063
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [ ncurses ];
> +
> +  nativeBuildInputs = [ tinyxxd ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D dvd $out/bin/${finalAttrs.meta.mainProgram}

Does this really need to be overriden? AFAIK, upstream makefile defines an `install` target.

Maybe something like `env.DESTDIR = "$out"`? And I think `finalAttrs` can be removed after that.
