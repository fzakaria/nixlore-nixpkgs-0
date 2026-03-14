From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 17:20:27 +0000
Message-ID: <499456.rc2935550695@nixpkgs.nixlore.dev>
In-Reply-To: <499456.rc2935423224@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.rc2935423224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935550695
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

Overriding python3 is the old way to do this. Once #271387 landed, we no longer needed to use `rec`/`overridePythonAttrs` when building a python package; we could use `finalAttrs` and the same override as the rest of nixpkgs.

Of course, we're *terrible* at communicating changes like this so it proceeds by word of mouth.

In any case, my overrides are correct. :)
