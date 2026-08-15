From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtexprintf: init at 1.31
Date: Sat, 15 Aug 2026 06:56:17 +0000
Message-ID: <550552.rc3788779393@nixpkgs.nixlore.dev>
In-Reply-To: <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
References: <550552@nixpkgs.nixlore.dev> <550552.patch.fab224be86a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550552#discussion_r3788779393
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  strictDeps = true;
> +
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

```suggestion
  passthru.updateScript = nix-update-script { };
```
nit: I think `nix-update-script` might be the better option here, I believe it handles GitHub better.
