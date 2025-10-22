From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:26:35 +0000
Message-ID: <445238.rc2450135648@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450135648
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    npmFlags = [ "--legacy-peer-deps" ];
> +
> +    installPhase = ''
> +      mkdir -p $out/share
> +      cp -r build $out/share/build
> +      cp package*.json $out/share
> +      cp -r node_modules $out/share
> +    '';

```suggestion
    installPhase = ''
      runHook preInstall
    
      mkdir -p $out/share
      cp -r build $out/share/build
      cp package*.json $out/share
      cp -r node_modules $out/share
      
      runHook postInstall
    '';
```
