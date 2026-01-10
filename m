From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/fish: set absolute path in babelfishTranslate
Date: Sat, 10 Jan 2026 08:49:58 +0000
Message-ID: <478669.rc2678466471@nixpkgs.nixlore.dev>
In-Reply-To: <478669.rc2678459078@nixpkgs.nixlore.dev>
References: <478669@nixpkgs.nixlore.dev> <478669.rc2678459078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478669#discussion_r2678466471
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -48,7 +48,7 @@ let
>      path: name:
>      pkgs.runCommandLocal "${name}.fish" {
>        nativeBuildInputs = [ pkgs.babelfish ];

No, I think we still need to keep that, as that's the actual package ran at build time.

This should ideally only change the argv0 that babelfish sees so that [babelFishLocation](https://github.com/bouk/babelfish/blob/f072ccd68910dc9a63ef3a89ba97b8d39e681bac/translate/translate.go#L20) will be correctly set here: https://github.com/bouk/babelfish/blob/f072ccd68910dc9a63ef3a89ba97b8d39e681bac/main.go#L28-L35.
