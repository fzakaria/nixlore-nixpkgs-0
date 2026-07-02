From: "MathisWellmann" <MathisWellmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iggy: init 0.8.0, nixos/iggy: init
Date: Thu, 02 Jul 2026 13:54:41 +0000
Message-ID: <519080.rc3513590691@nixpkgs.nixlore.dev>
In-Reply-To: <519080.patch.ff5e7f2f604f@nixpkgs.nixlore.dev>
References: <519080@nixpkgs.nixlore.dev> <519080.patch.ff5e7f2f604f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519080#discussion_r3513590691
X-GitHub-Login: MathisWellmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/iggy/package.nix b/pkgs/by-name/ig/iggy/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ hwloc ];
> +

Would it be possible to include the `iggy-web-ui` functionality in this package as well?

I'm thinking of something like this:
```suggestion
          preBuild = ''
            # Place pre-built Web UI assets where rust-embed expects them.
            mkdir -p web/build
            cp -rL --no-preserve=mode ${webUI} web/build/static
          '';
```
where we'd need to have:
```
      # Build the embedded Web UI (SvelteKit static adapter).
      # importNpmLock derives dependency hashes from package-lock.json,
      # so no manual npmDepsHash re-pinning when the lockfile changes.
      webUI = pkgs.buildNpmPackage {
        pname = "iggy-web-ui";
        version = (builtins.fromJSON (builtins.readFile ./web/package.json)).version;
        src = ./web;
        npmDeps = pkgs.importNpmLock {npmRoot = ./web;};
        npmConfigHook = pkgs.importNpmLock.npmConfigHook;
        buildPhase = ''
          npm run build:static
        '';
        installPhase = ''
          cp -r build/static $out
        '';
      };

```

Similar to how Its done in my fork of the project:
https://github.com/MathisWellmann/iggy/blob/be096e6c799420d29bf3ce28de801696deede80f/flake.nix#L53
