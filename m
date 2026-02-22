From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: switch to buildNpmPackage
Date: Sun, 22 Feb 2026 19:37:33 +0000
Message-ID: <493097.rc2838417762@nixpkgs.nixlore.dev>
In-Reply-To: <493097.rc2838406590@nixpkgs.nixlore.dev>
References: <493097@nixpkgs.nixlore.dev> <493097.rc2838406590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493097#discussion_r2838417762
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharedown/package.nix b/pkgs/by-name/sh/sharedown/package.nix
> @@ -1,44 +1,63 @@
> [...]
> +  buildInputs = [
> +    libsecret
> +  ];
> +
> +  strictDeps = true;
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.PUPPETEER_SKIP_DOWNLOAD = "1";

> You can merge this in one env =, and this will probably fail with __structuredAttrs = true. Also lets add __structuredAttrs = true to prevent regressions

Surprising, but I guess that `env = { ... }` is more readable so I don't mind.
