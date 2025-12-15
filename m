From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Mon, 15 Dec 2025 20:58:18 +0000
Message-ID: <457790.rc2620828140@nixpkgs.nixlore.dev>
In-Reply-To: <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev> <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#discussion_r2620828140
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  preBuild = ''
> +    cp -r ${src-xputty}/* ./libxputty/
> +    chmod -R u+w .
> +
> +    # see Fluida/Makefile: this wants to install in ~/.lv2
> +    # so we need to set the HOME variable to a writable location:
> +    export HOME=$(mktemp -d)

```suggestion
```
Remove this and add `writableTmpDirAsHomeHook` to `nativeBuildInputs`.

Also, why setting `$lv2dir`? is it used by cmake?
If not, just hardcode `$HOME/lv2dir` in `postInstall`.
