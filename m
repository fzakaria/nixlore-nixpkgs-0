From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Wed, 10 Sep 2025 05:01:56 +0000
Message-ID: <441378.rc2335557853@nixpkgs.nixlore.dev>
In-Reply-To: <441378.patch.da83d967c347@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev> <441378.patch.da83d967c347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#discussion_r2335557853
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitro/package.nix b/pkgs/by-name/ni/nitro/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # Compile with size optimisations for minimal targets
> +  buildFlags = lib.optionalString stdenv.hostPlatform.isStatic "tiny";
> +  installPhase = ''
> +    installBin nitro nitroctl
> +
> +    mv halt.8 nitro-halt.8
> +    installManPage nitro.8 nitro-halt.8 nitroctl.1
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    installBin nitro nitroctl

    mv halt.8 nitro-halt.8
    installManPage nitro.8 nitro-halt.8 nitroctl.1
    runHook postInstall
  '';
```
phases must remain adjustable
