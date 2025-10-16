From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Thu, 16 Oct 2025 04:59:31 +0000
Message-ID: <452097.rc2434576304@nixpkgs.nixlore.dev>
In-Reply-To: <452097.patch.918f43485be1@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.patch.918f43485be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2434576304
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D fireminipro --target-directory=$out/bin
> +    runHook postInstall
> +  '';

```suggestion

    if [ "$system" = "x86_64-darwin" ] || [ "$system" = "aarch64-darwin" ]; then
      install -D fireminipro.app/Contents/MacOS/fireminipro --target-directory=$out/bin
    else
      install -D fireminipro --target-directory=$out/bin
    fi

    runHook postInstall
  '';

  patches = [ ./darwin-finder.patch ];

```
