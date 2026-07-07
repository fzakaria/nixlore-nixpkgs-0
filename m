From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Tue, 07 Jul 2026 17:42:55 +0000
Message-ID: <539305.rc3538526162@nixpkgs.nixlore.dev>
In-Reply-To: <539305.patch.8ca349a45313@nixpkgs.nixlore.dev>
References: <539305@nixpkgs.nixlore.dev> <539305.patch.8ca349a45313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539305#discussion_r3538526162
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -20,7 +20,7 @@ let
>      with pkgs;
>      [
>        cosmic-applets
> -      cosmic-applibrary

If a user has an existing overlay like this
```
(final: prev: {
  cosmic-applibrary = prev.cosmic-applibrary.override { foo = "bar"; };
})
```
it will not apply anymore since the module uses the new attribute instead
