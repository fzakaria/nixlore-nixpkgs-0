From: "yuanw" <yuanw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.emacs-application-framework: use xdotool when available.
Date: Mon, 01 Sep 2025 15:22:26 +0000
Message-ID: <438289.rc2314222099@nixpkgs.nixlore.dev>
In-Reply-To: <438289.rc2312794218@nixpkgs.nixlore.dev>
References: <438289@nixpkgs.nixlore.dev> <438289.rc2312794218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438289#discussion_r2314222099
X-GitHub-Login: yuanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -46,7 +47,8 @@ let
>        git
>        nodejs
>        wmctrl
> -      xdotool
> +      (lib.optionals (lib.meta.availableOn stdenv.hostPlatform xdotool)

ah. i missed `()` bit. thanks
