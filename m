From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Wed, 10 Dec 2025 16:14:22 +0000
Message-ID: <451424.rc2607309054@nixpkgs.nixlore.dev>
In-Reply-To: <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2607309054
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,49 @@
> [...]
> +              value =
> +                lib.optionalAttrs (value ? "meta") { meta = value.meta; }
> +                // lib.optionalAttrs (value ? "name") { name = value.name; }
> +                // lib.optionalAttrs (value ? "outputName") { outputName = value.outputName; }
> +                // lib.optionalAttrs (value ? "outputs") { outputs = value.outputs; }
> +                // lib.optionalAttrs (value ? "pname") { pname = value.pname; }
> +                // lib.optionalAttrs (value ? "system") { system = value.system; }
> +                // lib.optionalAttrs (value ? "version") { version = value.version; };

I believe this could be faster, but I didn't test, like this:


```suggestion
              value = {
                ${if value ? "meta" then "meta" else null} = value.meta;
                ...
              };
```

At least this style is used in all mkDerivation code for peformance reasons, IIUC.
