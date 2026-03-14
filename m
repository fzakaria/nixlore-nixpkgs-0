From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 19:01:28 +0000
Message-ID: <499456.rc2935672986@nixpkgs.nixlore.dev>
In-Reply-To: <499456.rc2935423224@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.rc2935423224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935672986
X-GitHub-Login: sarahec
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

Yes, we might have to do something different if `tulir-telethon` was a standalone package or exported from `mautrix-telegram`.

There were some real nightmares with overriding the local package set before building as that change leaked out to all dependent packages. So we'd override numpy to version 1 for one package and we now have a set of packages break when building with the inherited numpy 1 instead of numpy 2 as expected. The local `overrideAttrs` is safer as the dependency remains local to the package and doesn't leak out downstream.
