From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyworktree: init at 1.17.0
Date: Wed, 07 Jan 2026 15:27:06 +0000
Message-ID: <477660.rc2668912289@nixpkgs.nixlore.dev>
In-Reply-To: <477660.patch.55858c8b704d@nixpkgs.nixlore.dev>
References: <477660@nixpkgs.nixlore.dev> <477660.patch.55858c8b704d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477660#discussion_r2668912289
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

Install https://github.com/chmouel/lazyworktree/blob/main/shell/functions.shell to `$out/share/lazyworktree`. Later it may be used by module systems.

Also install manpage:

```
postInstall = ''
  install -Dm444 shell/functions.shell -t $out/share/lazyworktree
  installManpage lazyworktree.1
'';
```

(Needs `installShellFiles` in `nativeBuildInputs`)
