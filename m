From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pub2nix.generatePackageGraph: init
Date: Mon, 25 Aug 2025 14:09:38 +0000
Message-ID: <434957.rc2298222376@nixpkgs.nixlore.dev>
In-Reply-To: <434957.r3151247749@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev> <434957.r3151247749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957#discussion_r2298222376
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/pub2nix/package-graph/default.nix b/pkgs/build-support/dart/pub2nix/package-graph/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      inherit (src) packageRoot;
> +    }
> +  );
> +in
> +(runCommand ((if name != null then "${name}-" else "") + "package-graph.json") {
> +  inherit packages pubspecFile;
> +
> +  nativeBuildInputs = [ (python3.withPackages (ps: with ps; [ pyyaml ])) ];

```suggestion
  nativeBuildInputs = [ python3 python3Packages.pyyaml ];
```

Python packages get added to the PYTHONPATH through setup hooks, so there's no need to build a wrapper here.
