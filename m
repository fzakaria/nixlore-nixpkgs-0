From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 12:26:48 +0000
Message-ID: <506150.rc3069451373@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069451373
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      };
> +    in
> +    stdenvNoCC.mkDerivation {
> +      pname = "mpm";
> +      inherit version;
> +      src =
> +        let
> +          source = supportedPlatforms.${stdenvNoCC.hostPlatform.system};

```suggestion
          source = supportedPlatforms.${stdenvNoCC.hostPlatform.system} or (throw "MPM is unavailable on ${stdenvNoCC.hostPlatform.system}");
```

This is necessary due to release checks, which unfortunately do not run as part of CI.
