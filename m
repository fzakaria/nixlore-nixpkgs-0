From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Sat, 17 Oct 2026 17:27:58 +0000
Message-ID: <574658.rc4303726513@nixpkgs.nixlore.dev>
In-Reply-To: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev> <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#discussion_r4303726513
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # frida (optional dependency) installs a platform binary via
> +    # prebuild-install, which cannot work in the sandbox. None of the other
> +    # dependencies have install scripts.
> +    npmFlags = [ "--ignore-scripts" ];
> +
> +    # dist/ in the npm tarball is already built
> +    dontNpmBuild = true;

The source build compiles `dist/` and generates the bundled skill. Turbo is only used by upstream's `build` script; `compile` runs `tsc` and the bundler directly.

```suggestion
    npmBuildScript = "compile";
    postBuild = "node scripts/generate-skill-metadata.mjs";
```
