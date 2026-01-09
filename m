From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.18.0_=E2=86=92_0.19.1?=
Date: Fri, 09 Jan 2026 13:05:57 +0000
Message-ID: <478390.rc2676133198@nixpkgs.nixlore.dev>
In-Reply-To: <478390.rc2676029681@nixpkgs.nixlore.dev>
References: <478390@nixpkgs.nixlore.dev> <478390.rc2676029681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478390#discussion_r2676133198
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -1,59 +1,41 @@
> [...]
> -  pypaBuildFlags = [
> -    "--config-setting=--global-option=--dynamic-link-zstd"
> -  ];
> +  dependencies =
> +    lib.optionals (pythonOlder "3.13") [
> +      typing-extensions
> +    ]
> +    ++ lib.optionals (pythonOlder "3.14") [

That's good to know, thanks.

I think I'd still rather explicitly mirror upstream's requirements though... Having `pythonOlder` here makes it a bit more self-documenting, avoids needlessly passing a null down to mkDerivation, handles any future hypothetical refactor where `backports-zstd` throws or warns, etc.
