From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-for-mac: Add native macOS Tidal client
Date: Thu, 23 Apr 2026 18:01:31 +0000
Message-ID: <512749.rc3132805496@nixpkgs.nixlore.dev>
In-Reply-To: <512749.patch.04ab91749789@nixpkgs.nixlore.dev>
References: <512749@nixpkgs.nixlore.dev> <512749.patch.04ab91749789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512749#discussion_r3132805496
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-for-mac/package.nix b/pkgs/by-name/ti/tidal-for-mac/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontBuild = true;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/Applications"
> +    cp -a "$src" "$out/Applications/Tidal.app"

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p "$out/Applications/Tidal.app"
    cp -R Contents "$out/Applications/Tidal.app/"
```

(trailing slashes are significant here)
