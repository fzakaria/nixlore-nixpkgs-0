From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Wed, 04 Feb 2026 13:07:41 +0000
Message-ID: <486900.rc2763940607@nixpkgs.nixlore.dev>
In-Reply-To: <486900.patch.ece36771b620@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev> <486900.patch.ece36771b620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#discussion_r2763940607
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postInstall = ''
> -    install -Dt $out/share/icons/hicolor/256x256 $src/gui/images/opentrack.png
> +    install -Dt $out/share/icons/hicolor/256x256/apps $src/gui/images/opentrack.png

```suggestion
    install -Dt $out/share/icons/hicolor/256x256/apps ../gui/images/opentrack.png
```

Please don't copy directly from `$src` as this will bypass patches.
