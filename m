From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Fri, 20 Mar 2026 14:20:34 +0000
Message-ID: <500184.rc2966047469@nixpkgs.nixlore.dev>
In-Reply-To: <500184.patch.318f1c48f0d9@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev> <500184.patch.318f1c48f0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#discussion_r2966047469
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ]
> +  ++ lib.optional withManpages "-Dman-pages"
> +  ++ lib.optional xwaylandSupport "-Dxwayland";
> +
> +  postInstall = ''
> +    install contrib/river.desktop -Dt $out/share/wayland-sessions
> +    install -Dm755 example/init -t $out/example/
> +  '';

```suggestion
```

The init example no longer exists, and I'm not sure we should ship river.desktop at all, but instead let WMs produce their own.

Removing this postInstall, and rebasing on master, gets the package building.
