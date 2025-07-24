From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shapr3d: init at 5.910.0.9193
Date: Thu, 24 Jul 2025 11:07:26 +0000
Message-ID: <427948.rc2228204323@nixpkgs.nixlore.dev>
In-Reply-To: <427948.patch.c6e5dfbd938d@nixpkgs.nixlore.dev>
References: <427948@nixpkgs.nixlore.dev> <427948.patch.c6e5dfbd938d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427948#discussion_r2228204323
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shapr3d/package.nix b/pkgs/by-name/sh/shapr3d/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ undmg ];
> +
> +  sourceRoot = "Shapr3D.app";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications/Shapr3D.app
> +    cp -R . $out/Applications/Shapr3D.app

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications
    cp -R Shapr3D.app $out/Applications
```
`sourceRoot` is more for cases when you need to run a bit more intricate executable, like `make`
