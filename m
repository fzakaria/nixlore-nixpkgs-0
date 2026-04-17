From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido-desktop: fix exec in desktop file
Date: Fri, 17 Apr 2026 06:29:27 +0000
Message-ID: <510748.rc3098301312@nixpkgs.nixlore.dev>
In-Reply-To: <510748.patch.6d328b2c60a3@nixpkgs.nixlore.dev>
References: <510748@nixpkgs.nixlore.dev> <510748.patch.6d328b2c60a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510748#discussion_r3098301312
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido-desktop/package.nix b/pkgs/by-name/ca/caido-desktop/package.nix
> @@ -71,6 +71,8 @@ let
>      extraInstallCommands = ''
>        install -m 444 -D ${appimageContents}/caido.desktop \
>          -t $out/share/applications
> +      substituteInPlace $out/share/applications/caido.desktop \
> +        --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=caido-desktop"

```suggestion
        --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=${pname} %U"
```
