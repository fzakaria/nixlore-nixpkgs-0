From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.3.0
Date: Thu, 31 Jul 2025 18:34:58 +0000
Message-ID: <427561.rc2246108340@nixpkgs.nixlore.dev>
In-Reply-To: <427561.patch.3090213d52ff@nixpkgs.nixlore.dev>
References: <427561@nixpkgs.nixlore.dev> <427561.patch.3090213d52ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427561#discussion_r2246108340
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  makeWrapperArgs = [
> +    "--add-flags"
> +    "--log=false"
> +  ];
> +
> +  # Make the main executable available under a more intuitive name.
> +  postInstall = ''
> +    mkdir -p $out/bin/AssetRipper

```suggestion
    mkdir -p $out/bin
```
Actually the `mkdir` is unnecessary because we assumed `AssetRipper.GUI.Free` exists.
