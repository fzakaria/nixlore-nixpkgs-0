From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyworktree: init at 1.17.0
Date: Wed, 07 Jan 2026 15:27:49 +0000
Message-ID: <477660.rc2668915121@nixpkgs.nixlore.dev>
In-Reply-To: <477660.patch.55858c8b704d@nixpkgs.nixlore.dev>
References: <477660@nixpkgs.nixlore.dev> <477660.patch.55858c8b704d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477660#discussion_r2668915121
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # Tests require git and are integration tests
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"

Add
```
doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
```

to ensure the override path doesn't change
