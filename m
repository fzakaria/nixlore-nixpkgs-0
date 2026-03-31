From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Tue, 31 Mar 2026 16:24:23 +0000
Message-ID: <492656.rc3016975077@nixpkgs.nixlore.dev>
In-Reply-To: <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev> <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656#discussion_r3016975077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/happy-coder/package.nix b/pkgs/by-name/ha/happy-coder/package.nix
> @@ -4,56 +4,99 @@
> [...]
> +
> +    # Copy nohoisted dependencies from the CLI workspace
> +    if [ -d packages/happy-cli/node_modules ]; then
> +      cp -rn packages/happy-cli/node_modules/. "$packageOut/node_modules/"
> +    fi
> +
> +    # Install the built workspace dependency
> +    rm -rf "$packageOut/node_modules/@slopus/happy-wire"

```suggestion
    rm -r "$packageOut/node_modules/@slopus/happy-wire"
```
