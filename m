From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Mon, 20 Jul 2026 14:50:19 +0000
Message-ID: <542443.rc3615194134@nixpkgs.nixlore.dev>
In-Reply-To: <542443.rc3592353732@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.rc3592353732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3615194134
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/setup-hook.sh b/pkgs/by-name/ka/kalamine/setup-hook.sh
> @@ -0,0 +1,48 @@
> +if [ -z "${sourceRoot-}" ]; then
> +  export KEYMAP_PATH="$src"
> +else
> +  export KEYMAP_PATH="${NIX_BUILD_TOP}/${sourceRoot}"
> +fi

There are some funny things with this code:

1. `sourceRoot` is always set (as long as it is unpacked, which for these it always should be), so I'm unsure what it's actually checking
2. Does it need to be an absolute path? During the build phase the hook will be inside the `sourceRoot`, so can you just run `kalamine build .` or something similar? 

It also has a code path that does something bad, which is use `src`. This is the unpacked source in the read-only Nix store. This has some downsides:

1. If the source is fetched with `fetchurl` it just won't work at all
2. If the user adds some patches, these patches will not be used at all

The only time that `sourceRoot` would not be set would be if someone set `dontUnpack = true`. Which in a build makes no sense to ever set.
