From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-handler: improve packaging
Date: Fri, 13 Nov 2026 12:56:05 +0000
Message-ID: <587591.rc4563515463@nixpkgs.nixlore.dev>
In-Reply-To: <587591.patch.3b58e85255d5@nixpkgs.nixlore.dev>
References: <587591@nixpkgs.nixlore.dev> <587591.patch.3b58e85255d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587591#discussion_r4563515463
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -22,15 +22,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      install -Dm644 share/linux/mpv-handler-debug.desktop -t $out/share/applications/
>      install -Dm644 share/linux/config.toml -t $out/share/doc/mpv-handler/
>  
> +    for desktop in $out/share/applications/*.desktop; do
> +      substituteInPlace $desktop \
> +        --replace-fail "Exec=mpv-handler %u" "Exec=$out/bin/mpv-handler %u"
> +    done
> +

```suggestion
```
Please do not do this, resolution via the PATH is fine.
See https://github.com/NixOS/nixpkgs/issues/308324 for discussion.
