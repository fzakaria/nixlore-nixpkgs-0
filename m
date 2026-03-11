From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/node/import-npm-lock: use structuredAttrs instead of passAsFile
Date: Wed, 11 Mar 2026 20:50:54 +0000
Message-ID: <498929.rc2920933616@nixpkgs.nixlore.dev>
In-Reply-To: <498929.patch.e00cfe671f3e@nixpkgs.nixlore.dev>
References: <498929@nixpkgs.nixlore.dev> <498929.patch.e00cfe671f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498929#discussion_r2920933616
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -157,18 +157,15 @@ lib.fix (self: {
> [...]
>  
> -        passAsFile = [
> -          "package"
> -          "packageLock"
> -        ];
> -
>          package = toJSON packageJSON';
>          packageLock = toJSON packageLock';

What about `builtins.toFile` on these?
