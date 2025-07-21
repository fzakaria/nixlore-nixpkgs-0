From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: fix eval without enableCrossCompilation
Date: Mon, 21 Jul 2025 15:59:56 +0000
Message-ID: <427181.rc2219625771@nixpkgs.nixlore.dev>
In-Reply-To: <427181.patch.bd06437b4d20@nixpkgs.nixlore.dev>
References: <427181@nixpkgs.nixlore.dev> <427181.patch.bd06437b4d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427181#discussion_r2219625771
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -23,8 +23,7 @@ assert
>      inherit (lib) intersectLists platforms concatStringsSep;
>      workingPlatforms = intersectLists platforms.linux (with platforms; x86_64 ++ aarch64 ++ riscv64);
>    in
> -  (enableCrossCompilation -> !(isLinux && is64bit))
> -  -> builtins.throw ''
> +  (enableCrossCompilation -> !(isLinux && is64bit)) ''

> error: attempt to call something which is not a function but a Boolean: false

This is being interpreted as applying the string to the boolean condition.

I'm guessing the `assert` keyword needs to be moved after the `let in` block, so that the boolean is applied to `assert` instead.

EDIT: can use `throwIf`, `throwIfNot`, or `assertMsg`
