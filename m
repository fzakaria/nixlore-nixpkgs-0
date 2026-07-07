From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Tue, 07 Jul 2026 17:53:05 +0000
Message-ID: <539305.rc3538583858@nixpkgs.nixlore.dev>
In-Reply-To: <539305.rc3538526162@nixpkgs.nixlore.dev>
References: <539305@nixpkgs.nixlore.dev> <539305.rc3538526162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539305#discussion_r3538583858
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -20,7 +20,7 @@ let
>      with pkgs;
>      [
>        cosmic-applets
> -      cosmic-applibrary

I see, yeah. I'm too sleepy.

I think the solution here is to make the derivation in `pkgs/by-name/co/cosmic-applibrary/package.nix` an alias of `pkgs/by-name/co/cosmic-app-library.nix`; keep the module as-is and revert `alias.nix`. That way when `cosmic-applibray` is overridden with an overlay, it is actually `cosmic-app-library` that is overridden.

That's the best idea sleepy me has at the moment.
