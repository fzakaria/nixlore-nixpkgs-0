From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgtcalc: init at 0-unstable-2025-10-11
Date: Fri, 20 Feb 2026 00:46:10 +0000
Message-ID: <490759.rc2830837709@nixpkgs.nixlore.dev>
In-Reply-To: <490759.patch.2576304f74c5@nixpkgs.nixlore.dev>
References: <490759@nixpkgs.nixlore.dev> <490759.patch.2576304f74c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490759#discussion_r2830837709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  configurePhase = generated.configure;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    binPath="$(swiftpmBinPath)"
> +    mkdir -p $out/bin
> +    cp $binPath/${finalAttrs.pname} $out/bin/

```suggestion
    mkdir -p $out/bin
    cp $(swiftpmBinPath)/cgtcalc $out/bin/
```
