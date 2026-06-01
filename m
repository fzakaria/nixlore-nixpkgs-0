From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peppercarrot-fonts: init at v1.0.0
Date: Mon, 01 Jun 2026 22:23:51 +0000
Message-ID: <464636.rc3337508608@nixpkgs.nixlore.dev>
In-Reply-To: <464636.patch.cd3a7e4833e4@nixpkgs.nixlore.dev>
References: <464636@nixpkgs.nixlore.dev> <464636.patch.cd3a7e4833e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464636#discussion_r3337508608
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peppercarrot-fonts/package.nix b/pkgs/by-name/pe/peppercarrot-fonts/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    installFonts
> +  ];
> +
> +  # Those are only built as woff2
> +  buildPhase = ''
> +    fontforge -lang=ff -c 'Open("Latin/sources/Handserah.sfd"); Generate("Latin/Handserah.otf")'
> +    fontforge -lang=ff -c 'Open("Latin/sources/PepperCarrot.sfd"); Generate("Latin/PepperCarrot.otf")'
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    fontforge -lang=ff -c 'Open("Latin/sources/Handserah.sfd"); Generate("Latin/Handserah.otf")'
    fontforge -lang=ff -c 'Open("Latin/sources/PepperCarrot.sfd"); Generate("Latin/PepperCarrot.otf")'
    runHook postBuild
  '';
```
