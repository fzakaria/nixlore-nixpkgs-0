From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usagi: init at 1.3.0
Date: Mon, 17 Aug 2026 09:15:00 +0000
Message-ID: <553332.rc3795133245@nixpkgs.nixlore.dev>
In-Reply-To: <553332.r4950107320@nixpkgs.nixlore.dev>
References: <553332@nixpkgs.nixlore.dev> <553332.r4950107320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553332#discussion_r3795133245
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usagi/package.nix b/pkgs/by-name/us/usagi/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "--skip=templates::tests::ensure_cached_forces_redownload_when_no_cache"
> +    "--skip=templates::tests::ensure_cached_surfaces_404_with_helpful_hint"
> +  ];
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux "patchelf --add-rpath ${
> +    lib.makeLibraryPath [ libglvnd ]
> +  } $out/bin/usagi";
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
This will help you as a maintainer to keep usage up to date.
Just don't forget to add nix-update-script as an input
