From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Tue, 26 Aug 2025 03:24:19 +0000
Message-ID: <434957.rc2299645235@nixpkgs.nixlore.dev>
In-Reply-To: <434957.patch.f0680ae0e267@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.patch.f0680ae0e267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2299645235
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/pub2nix/package-graph.py b/pkgs/build-support/dart/pub2nix/package-graph.py
> @@ -0,0 +1,58 @@
> [...]
> +        "name": pubspec["name"],
> +        "version": pubspec.get("version") or "0.0.0",
> +        "dependencies": list((pubspec.get("dependencies") or {}).keys()),
> +    }
> +    if dev_dependencies:
> +        package["devDependencies"] = list(
> +            (pubspec.get("dev_dependencies") or {}).keys()
> +        )

```suggestion
    package = {
        "name": pubspec["name"],
        "version": pubspec.get("version") or "0.0.0",
        "dependencies": list(pubspec.get("dependencies") or {}),
    }
    if dev_dependencies:
        package["devDependencies"] = list(pubspec.get("dev_dependencies") or {})
```

Equivalent and slightly faster
