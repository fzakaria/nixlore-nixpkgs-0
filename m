From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usagi: init at 1.3.0
Date: Sun, 16 Aug 2026 15:20:44 +0000
Message-ID: <553332.rc3792082680@nixpkgs.nixlore.dev>
In-Reply-To: <553332.r4946496466@nixpkgs.nixlore.dev>
References: <553332@nixpkgs.nixlore.dev> <553332.r4946496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553332#discussion_r3792082680
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usagi/package.nix b/pkgs/by-name/us/usagi/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      ''
> +        patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/usagi
> +      '';
> +
> +  meta = {
> +    description = "2D game engine for making pixel art games in Lua 5.5";
> +    homepage = "https://usagiengine.com";
> +    changelog = "https://codeberg.org/brettchalupa/usagi/raw/tag/${finalAttrs.version}/CONTRIBUTING.md";

```suggestion
    changelog = "https://codeberg.org/brettchalupa/usagi/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
```
1. you should point to the CHANGELOG and not the CONTRIBUTING.md
2. you should use tag instead of version (because of the missing 'v')
3. the raw is unnecessary
