From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 18:30:46 +0000
Message-ID: <499456.rc2935627764@nixpkgs.nixlore.dev>
In-Reply-To: <499456.rc2935423224@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.rc2935423224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935627764
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,31 +1,46 @@
> [...]
>    withE2BE ? true,
>  }:
>  
>  let
> -  python = python3.override {
> -    self = python;
> -    packageOverrides = self: super: {
> -      tulir-telethon = self.telethon.overridePythonAttrs (oldAttrs: rec {

Wait, aren't those two different things?

1. Overriding with `overrideAttrs` instead of `overridePythonAttrs` — I'm not arguing against that. From what I understand, this should work since https://github.com/NixOS/nixpkgs/pull/267296 happened (as you pointed out).
2. Overriding `python3` with `packageOverrides` — From what I understand, doing that would override `tulir-telethon` across the whole (local) package set `python.pkgs`, whereas just adding the overridden `tulir-telethon` to `dependencies` would not.

This would be a problem if some other dependency in the tree also started to depend on a `tulir-telethon`. Admittedly, this is rather unlikely since we don't even have `tulir-telethon` in the global package set atm. But in that scenario, we would run into a path conflict, right? That's why I thought using `packageOverrides` was generally preferred over just adding an overridden dependency to `dependencies`.

(Not considering this blocking or anything ofc, as I guess it would be pretty unlikely that we actually run into this issue with the package.)
