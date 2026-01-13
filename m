From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 13 Jan 2026 18:57:24 +0000
Message-ID: <479368.rc2687685015@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2687685015
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/opt/hytale-launcher
> +      cp -r . $out/opt/hytale-launcher/
> +      chmod +x $out/opt/hytale-launcher/hytale-launcher
> +      runHook postInstall
> +    '';
> +  };

`fetchzip` is a derivation as well based on `stdenvNoCC.mkDerivation`, so what you're essentially doing is copying from one drv to another, can be simplified:
```suggestion
  src = fetchzip {
    inherit (currentSource) url hash;
    stripRoot = false;
  };
```

Then for `buildFHSEnv` you can do `runScript = "${src}/hytale-launcher";`.
