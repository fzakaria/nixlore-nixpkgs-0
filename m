From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:58:27 +0000
Message-ID: <574361.rc4283234431@nixpkgs.nixlore.dev>
In-Reply-To: <574361.patch.aafc4bd3b487@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.patch.aafc4bd3b487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4283234431
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -95,20 +95,11 @@ let
>  
>    hasListedLicense =
>      assert areLicenseListsValid;
> -    list:
> +    list: attrs:
>      let

Let variable should be created _before_ `attrs:` so it's only made once.
