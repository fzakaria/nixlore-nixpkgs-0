From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: don't downgrade electron versions
Date: Mon, 24 Aug 2026 07:38:55 +0000
Message-ID: <555743.rc3841483853@nixpkgs.nixlore.dev>
In-Reply-To: <555743.rc3839166813@nixpkgs.nixlore.dev>
References: <555743@nixpkgs.nixlore.dev> <555743.rc3839166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555743#discussion_r3841483853
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
> @@ -91,9 +91,24 @@ buildNpmPackage (finalAttrs: {
>          PKG_FILE = toString ./package.nix;
>        };
>        text = ''
> +        current_electron_version="$(
> +          nix-instantiate --eval --json --strict -E \

You're right, I may have over-engineered this a bit
