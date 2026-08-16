From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:48:08 +0000
Message-ID: <490985.rc3792674835@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792674835
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      # Every single published Traefik plugin starts its version string with 'v'.
> +      url = "https://plugins.traefik.io/public/download/${moduleName}/v${version}";
> +      extension = "zip";
> +      stripRoot = false;
> +
> +      postFetch = ''
> +        export tmpdir=$(mktemp -d)
> +        mv $out/${moduleName}@v${version}/* $out/${moduleName}@v${version}/.* $tmpdir

```suggestion
        mv $out/${moduleName}@v${version}/. $tmpdir
```

Using `/.` will copy the entire contents of the directory without relying on globs, since it means "the current directory" without including the leading directory:
```sh
$ cp folder dest
dest/folder/file
dest/folder/.file
```
```sh
$ cp folder/. dest
dest/file
dest/.file
```
in pseudocode
