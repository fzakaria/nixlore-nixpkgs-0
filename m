From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Sat, 13 Jun 2026 19:45:05 +0000
Message-ID: <516105.rc3408512655@nixpkgs.nixlore.dev>
In-Reply-To: <516105.patch.1c02cdae7b15@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.patch.1c02cdae7b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3408512655
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/dashboard.nix b/pkgs/by-name/fr/frp/dashboard.nix
> @@ -0,0 +1,34 @@
> [...]
> +      sourceRoot = "source/web";
> +
> +      buildPhase = ''
> +        runHook preBuild
> +        cd ${name}
> +        npm run build
> +        runHook postBuild
> +      '';

```suggestion
      preBuild = ''
        pushd "${name}"
      '';
```

or even earlier in `postPatch`. Is there a reason why not in `sourceRoot`?
