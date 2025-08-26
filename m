From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Tue, 26 Aug 2025 03:52:25 +0000
Message-ID: <434957.rc2299679919@nixpkgs.nixlore.dev>
In-Reply-To: <434957.rc2299647904@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.rc2299647904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2299679919
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/pub2nix/package-graph.py b/pkgs/build-support/dart/pub2nix/package-graph.py
> @@ -0,0 +1,58 @@
> [...]
> +    package_graph = []
> +    root_package = get_package(Path("pubspec.yaml"), dev_dependencies=True)
> +    for data in package_config.get("packages", []):
> +        if data["name"] == root_package["name"] or data["rootUri"] == "flutter_gen":
> +            continue
> +        package_graph.append(
> +            get_package(
> +                Path(unquote(urlparse(data["rootUri"]).path)).resolve() / "pubspec.yaml"

To my understanding, this will just translate to something like `/nix/store/5a2q1ibwvyyfpynai4gl94axymzqds48-pub-analyzer_plugin-0.11.3/./pubspec.yaml`, which is a perfectly valid path that Python has no problem opening?
