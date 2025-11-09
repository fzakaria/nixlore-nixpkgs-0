From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Sun, 09 Nov 2025 18:40:35 +0000
Message-ID: <441878.rc2508248276@nixpkgs.nixlore.dev>
In-Reply-To: <441878@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2508248276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp themes/material_you.yaml $out

```suggestion
    install -Dt $out themes/material_you.yaml
```
though I'm not sure if we should use a subdirectory, so I suggest
```suggestion
    install -Dt $out/themes themes/material_you.yaml
```
or
```suggestion
    mkdir $out
    cp -r themes $out
```
in which case you'd have to use `${customThemesDir}/themes`.
Note that custom components also have a custom_components directory in the output.
