From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Mon, 10 Nov 2025 01:30:55 +0000
Message-ID: <459872.rc2508490615@nixpkgs.nixlore.dev>
In-Reply-To: <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2508490615
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +      --add-flags "--disable-update" \
> +      --add-flags "--disable-component-update" \
> +      --add-flags "--disable-breakpad" \
> +      --add-flags "--disable-background-networking" \
> +      --add-flags "--enable-features=UseOzonePlatform"
> +
> +    if [ -f usr/share/applications/rovium.desktop ]; then
> +      cp usr/share/applications/rovium.desktop $out/share/applications/

```suggestion
      install -D --mode=644 usr/share/applications/rovium.desktop \
        --target-directory=$out/share/applications
```
