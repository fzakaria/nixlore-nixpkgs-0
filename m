From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: don't downgrade electron versions
Date: Sun, 23 Aug 2026 17:45:48 +0000
Message-ID: <555743.rc3839166813@nixpkgs.nixlore.dev>
In-Reply-To: <555743.patch.642354e3c823@nixpkgs.nixlore.dev>
References: <555743@nixpkgs.nixlore.dev> <555743.patch.642354e3c823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555743#discussion_r3839166813
X-GitHub-Login: tree-sapii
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

Unfortunately, I am not as knowledge about the auto update scripts of nixpkgs, however since the update script gives you access to bash, could a simple regex do instead of a inline expr with a pipe?

Otherwise, seems fine to me.
