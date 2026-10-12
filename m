From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: introduce source.json files per version
Date: Mon, 12 Oct 2026 20:17:21 +0000
Message-ID: <560786.rc4251971390@nixpkgs.nixlore.dev>
In-Reply-To: <560786.rc4245681718@nixpkgs.nixlore.dev>
References: <560786@nixpkgs.nixlore.dev> <560786.rc4245681718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560786#discussion_r4251971390
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -1,12 +1,15 @@
> [...]
> +  jdk25,
>    lib,
> +  fetchurl,
>    stdenv,
>    gradle,
> +  nixpkgs-openjdk-updater,
>    extraConfig ? [ ],
> -  extraNativeBuildInputs ? [ ],

Well, `pandoc` is still necessary. To be honest, I don't know why it was needed at the time but not today anymore. I definitely added this ([commit](https://github.com/NixOS/nixpkgs/commit/cdce1070e8f3d980b05541d6adeef87ca498ba08#diff-8b664efd1b4725d97e8b6289c5dd58106d339b8999825395579c557f1598d00d)) because it failed otherwise. But looking into the [history](https://github.com/NixOS/nixpkgs/blame/master/pkgs/development/compilers/openjdk/generic.nix#L265-L266) of the base jdk (24/25) it seems `pandoc` should have been available as a dependency already when I initially added corretto25. :thinking:
