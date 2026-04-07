From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/node/import-npm-lock: use structuredAttrs instead of passAsFile
Date: Tue, 07 Apr 2026 17:59:34 +0000
Message-ID: <498929.rc3046929816@nixpkgs.nixlore.dev>
In-Reply-To: <498929.patch.e00cfe671f3e@nixpkgs.nixlore.dev>
References: <498929@nixpkgs.nixlore.dev> <498929.patch.e00cfe671f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498929#discussion_r3046929816
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -157,18 +158,15 @@ lib.fix (self: {
> [...]
> -        packageLock = toJSON packageLock';
> +        __structuredAttrs = true;
>        }
>        ''
>          mkdir $out
> -        cp "$packagePath" $out/package.json
> -        cp "$packageLockPath" $out/package-lock.json
> +        cp "${package}" > $out/package.json

2) This interpolates the entire attrset, which immediately fails
