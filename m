From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Fri, 03 Apr 2026 14:36:11 +0000
Message-ID: <506315.rc3033109824@nixpkgs.nixlore.dev>
In-Reply-To: <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3033109824
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,300 @@
> [...]
> +        yarnInstallHook
> +      ];
> +
> +      buildPhase = ''
> +        mkdir -p $out
> +
> +        export PATH=$PATH:$TMP/frontend/node_modules/.bin
> +        substituteInPlace $TMP/frontend/vite.config.ts --replace-warn "../../src/backend/InvenTree/web/static/web" "$out/static/web"

Use --replace-fail
