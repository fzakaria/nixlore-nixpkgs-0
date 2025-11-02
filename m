From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umka-lang: init at 1.5.4
Date: Sun, 02 Nov 2025 21:49:48 +0000
Message-ID: <457910.rc2485038230@nixpkgs.nixlore.dev>
In-Reply-To: <457910.r3409045457@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev> <457910.r3409045457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910#discussion_r2485038230
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umka/package.nix b/pkgs/by-name/um/umka/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail "RANLIB                = libtool -static -o" "RANLIB = ar -cru"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D build/umka $out/bin/umka

```suggestion
  installPhase = ''
    runHook preInstall

    install -D build/umka $out/bin/umka
```
