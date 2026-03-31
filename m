From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Tue, 31 Mar 2026 16:24:12 +0000
Message-ID: <492656.rc3016974078@nixpkgs.nixlore.dev>
In-Reply-To: <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev> <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656#discussion_r3016974078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/happy-coder/package.nix b/pkgs/by-name/ha/happy-coder/package.nix
> @@ -4,56 +4,99 @@
> [...]
> +    if [ -d packages/happy-cli/tools ]; then
> +      cp -r packages/happy-cli/tools "$packageOut/tools"
> +    fi
> +
> +    # Copy hoisted node_modules, removing workspace symlinks that would dangle
> +    cp -r node_modules "$packageOut/node_modules"
> +    for link in "$packageOut"/node_modules/{happy,happy-agent,happy-app,happy-app-logs,happy-server,@slopus/happy-wire}; do
> +      rm -rf "$link"

```suggestion
      rm -r "$link"
```
