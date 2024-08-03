From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:14:06 +0000
Message-ID: <331833.rc1702415038@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702415038
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vs-removegrain/package.nix b/pkgs/by-name/vs/vs-removegrain/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-UcS8EjZGCX00Pt5pAxBTzCiveTKS5yeFT+bQgXKnJ+k=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace-fail \
> +        "install_dir : join_paths(vapoursynth_dep.get_pkgconfig_variable('libdir'), 'vapoursynth')," \
> +        "install_dir : join_paths('${placeholder "out"}/lib/', 'vapoursynth'),"

Wouldn't this work, considering the `'` is already quoted by `"`, and does not have its non-variable-evaluating effect?

```suggestion
        "install_dir : join_paths('$out/lib/', 'vapoursynth'),"
```
