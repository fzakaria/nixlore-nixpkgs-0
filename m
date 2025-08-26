From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Tue, 26 Aug 2025 03:43:12 +0000
Message-ID: <434957.rc2299670103@nixpkgs.nixlore.dev>
In-Reply-To: <434957.rc2299647904@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.rc2299647904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2299670103
X-GitHub-Login: ghost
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

```
    {
      "name": "analyzer_plugin",
      "rootUri": "file:///nix/store/5a2q1ibwvyyfpynai4gl94axymzqds48-pub-analyzer_plugin-0.11.3/.",
      "packageUri": "lib/",
      "languageVersion": "3.0"
    }
```
Problems that may arise from the . after the path
