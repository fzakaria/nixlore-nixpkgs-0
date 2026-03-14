From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 15:43:35 +0000
Message-ID: <499456.rc2935423224@nixpkgs.nixlore.dev>
In-Reply-To: <499456.patch.a73ecb8d7a09@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.patch.a73ecb8d7a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935423224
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

Hmm, so my understanding was that overriding `python3` and adding overrides to `packageOverrides` is preferred as this causes the overrides to apply to the whole package set. But I'm not 100% sure about this as I haven't worked much with Python dependency overrides before.
