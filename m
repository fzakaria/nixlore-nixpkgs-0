From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Mon, 29 Sep 2025 13:06:55 +0000
Message-ID: <446981.rc2387894000@nixpkgs.nixlore.dev>
In-Reply-To: <446981.patch.b538e81bb4a1@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev> <446981.patch.b538e81bb4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#discussion_r2387894000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -52,83 +62,132 @@ let
> [...]
> +        env NODE_ENV=production npm exec -- rollup -c
> +      '';
> +
> +      installPhase = ''
> +        mkdir -p "$out/dashboard"
> +        cp -r "public/"* "$out/dashboard"
> +        cp -r "dist/web/"* "$out/dashboard"
> +      '';

```suggestion
      installPhase = ''
        runHook preInstall

        install -Dt "$out/dashboard" public/* dist/web/*

        runHook postInstall
      '';
```
I also don't really see a need for the dashboard subdir.
