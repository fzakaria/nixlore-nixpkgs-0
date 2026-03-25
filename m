From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:16:30 +0000
Message-ID: <461699.rc2988960230@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988960230
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/mkCataclysm.nix b/pkgs/games/cataclysm-dda/mkCataclysm.nix
> @@ -0,0 +1,192 @@
> [...]
> +        mkdir $app/Contents/MacOS
> +        launcher=$app/Contents/MacOS/Cataclysm.sh
> +        cat << EOF > $launcher
> +        #!${runtimeShell}
> +        $out/bin/cataclysm-tiles
> +        EOF
> +
> +        chmod 555 $launcher

If you do this, also add `makeShellWrapper` to `nativeBuildInputs` (for darwin)

Nit: I think this is cleaner and probably equivalent

```suggestion
        makeWrapper $out/bin/cataclysm-tiles $app/Contents/MacOS/Cataclysm.sh
```
