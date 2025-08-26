From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Tue, 26 Aug 2025 03:23:05 +0000
Message-ID: <434957.rc2299642071@nixpkgs.nixlore.dev>
In-Reply-To: <434957.patch.f0680ae0e267@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.patch.f0680ae0e267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2299642071
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/pub2nix/package-graph.py b/pkgs/build-support/dart/pub2nix/package-graph.py
> @@ -0,0 +1,58 @@
> [...]
> +from urllib.parse import unquote, urlparse
> +
> +import yaml
> +
> +
> +def get_package(pubspec_path: Path, dev_dependencies: bool = False):
> +    with pubspec_path.open("r", encoding="utf-8") as f:
> +        pubspec = yaml.safe_load(f)

```suggestion
        pubspec = yaml.load(f, Loader=yaml.CSafeLoader)
```

Nixpkgs's pyyaml is built with libyaml, so we can use it for speed.
