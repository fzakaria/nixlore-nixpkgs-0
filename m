From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Mon, 10 Nov 2025 00:13:27 +0000
Message-ID: <459872.rc2508428612@nixpkgs.nixlore.dev>
In-Reply-To: <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2508428612
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/opt $out/share/applications $out/share/icons/hicolor/512x512/apps
> +
> +    cp -r opt/Rovium $out/opt/
> +
> +    makeWrapper $out/opt/Rovium/rovium $out/bin/rovium \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \

```suggestion
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
```
