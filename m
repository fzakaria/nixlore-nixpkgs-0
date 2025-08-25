From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Mon, 25 Aug 2025 14:26:25 +0000
Message-ID: <434957.rc2298267513@nixpkgs.nixlore.dev>
In-Reply-To: <434957.r3151247749@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.r3151247749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2298267513
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/pub2nix/package-graph/generator.py b/pkgs/build-support/dart/pub2nix/package-graph/generator.py
> @@ -0,0 +1,47 @@
> [...]
> +    with Path(attrs.get("pubspecFile")).open("r", encoding="utf-8") as f:
> +        pubspec = yaml.safe_load(f)
> +        package_graphs.append({
> +            "name": pubspec.get("name"),
> +            "version": pubspec.get("version") or "0.0.0",
> +            "dependencies": list((pubspec.get("dependencies") or {}).keys()),
> +            "devDependencies": list((pubspec.get("dev_dependencies") or {}).keys()),
> +        })

Nit - there's a little bit of code here that may be clearer deduplicated.

The logic to parse a `pubspec.yaml` and generate an object for `package_graphs` can be moved into a function with a conditional parameter to include `devDependencies`.

This would more obviously separate the actions of generating the list of `pubspec.yaml`s and generating the package graph contents.
