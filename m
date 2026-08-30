From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 15:20:08 +0000
Message-ID: <541813.rc3889747126@nixpkgs.nixlore.dev>
In-Reply-To: <541813.patch.511eba40381d@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.patch.511eba40381d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3889747126
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -83,7 +83,10 @@ buildGoModule (finalAttrs: {
>    postInstall = ''
>      mkdir -p $out/share/plugins/
>      ${lib.concatMapStringsSep "\n" (plugin: ''
> -      ln -s ${plugin}/share/${plugin.pname}.ndp $out/share/plugins/
> +      find ${plugin}/share/ \
> +        -type f \
> +        -name "*.ndp" \
> +        -exec ln -s \{\} $out/share/plugins/${plugin.bundleName or plugin.pname}.ndp \;

```suggestion
        -exec ln -s {} $out/share/plugins/${plugin.bundleName or plugin.pname}.ndp \;
```

And here.
