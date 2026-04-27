From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Mon, 27 Apr 2026 23:03:05 +0000
Message-ID: <474696.rc3150626683@nixpkgs.nixlore.dev>
In-Reply-To: <474696.rc3143617826@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.rc3143617826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3150626683
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -49,29 +46,46 @@
> [...]
>        cd "$out"
> +
>        git rev-parse --short=8 HEAD > $out/COMMIT
>        date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
> -      find "$out" -name .git -print0 | xargs -0 rm -rf
> +
> +      pushd externals
> +      git submodule update --init --recursive \

zydis, sirit, and discord-rpc are all custom submodules for shadPS4 as seen in the repo.
