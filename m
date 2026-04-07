From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 19:15:25 +0000
Message-ID: <507648.rc3047324583@nixpkgs.nixlore.dev>
In-Reply-To: <507648.rc3046576836@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev> <507648.rc3046576836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648#discussion_r3047324583
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -26,7 +26,23 @@ let
>        ];
>  
>        exportVariables = lib.mapAttrsToList (
> -        n: v: ''export ${n}="${lib.concatStringsSep ":" v}"''
> +        n: v:
> +        ''export ${n}="${
> +          lib.concatStringsSep ":" (

thats fair - i mean i usually have some weird usecase and hope people understand 😅

im down with doing `escapeShellArg` and properly documenting it so that its not ambiguous anymore but scanning through nixpkgs i noticed some nasties here

https://github.com/NixOS/nixpkgs/blob/b0c04488ce5f08796d169940e1223af822cee902/nixos/modules/services/x11/urxvtd.nix#L44
https://github.com/NixOS/nixpkgs/blob/b0c04488ce5f08796d169940e1223af822cee902/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix#L34

and im not even sure if thats the end of it
so idk - ur call really - i could try and do some ast grepping to find more and fix them with `extraInit` + add `escapeShellArg` here or close this - im down for both either way
