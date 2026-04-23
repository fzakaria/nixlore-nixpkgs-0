From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-for-mac: Add native macOS Tidal client
Date: Thu, 23 Apr 2026 12:02:51 +0000
Message-ID: <512749.rc3130606139@nixpkgs.nixlore.dev>
In-Reply-To: <512749.patch.04ab91749789@nixpkgs.nixlore.dev>
References: <512749@nixpkgs.nixlore.dev> <512749.patch.04ab91749789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512749#discussion_r3130606139
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-for-mac/package.nix b/pkgs/by-name/ti/tidal-for-mac/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "2.41.3";
> +
> +  src = fetchurl {
> +    url = "https://download.tidal.com/desktop/mac/TIDAL.arm64.${finalAttrs.version}.zip";
> +    hash = "sha256-dO1HLdwkPZx4T2BmFQpebl1oFyoc9GM/0LfD93hO43M=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];

```suggestion
  src = fetchzip {
    url = "https://download.tidal.com/desktop/mac/TIDAL.arm64.${finalAttrs.version}.zip";
    hash = "sha256-dO1HLdwkPZx4T2BmFQpebl1oFyoc9GM/0LfD93hO43M=";
  };

  dontUnpack = true;
```

This would probably work to avoid unpacking the `.app`
