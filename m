From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] andyetitmoves: switch to autoPatchelfHook, fix GL deps, remove bundled libs, add legacy compat wrapper
Date: Sat, 13 Jun 2026 12:49:46 +0000
Message-ID: <528027.rc3407975212@nixpkgs.nixlore.dev>
In-Reply-To: <528027.patch.2c27994ce138@nixpkgs.nixlore.dev>
References: <528027@nixpkgs.nixlore.dev> <528027.patch.2c27994ce138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528027#discussion_r3407975212
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/andyetitmoves/package.nix b/pkgs/by-name/an/andyetitmoves/package.nix
> @@ -84,10 +76,34 @@ stdenv.mkDerivation rec {
> [...]
> +    ln -s ${libtheora}/lib/libtheoradec.so $out/lib/libtheora.so.0
> +
> +    binName=${if commercialVersion then "AndYetItMoves" else "AndYetItMovesDemo"}
> +
> +    # The permanent legacy compatibility wrapper
> +    makeWrapper $out/opt/andyetitmoves/lib/$binName $out/bin/$binName \
> +      --run "cd $out/opt/andyetitmoves" \
> +      --set SDL_VIDEODRIVER x11 \

If possible (I have no idea) this could have wayland support: 
```suggestion
      --set SDL_VIDEODRIVER ${if waylandSupport then "wayland" else "x11"} \
```

Where `waylandSupport` is a new toplevel function argument (that should probably default to `false`
