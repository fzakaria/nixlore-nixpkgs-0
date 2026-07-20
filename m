From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Mon, 20 Jul 2026 18:57:00 +0000
Message-ID: <542443.rc3616796448@nixpkgs.nixlore.dev>
In-Reply-To: <542443.rc3592353732@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.rc3592353732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3616796448
X-GitHub-Login: xaltsc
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

1. There are actually several (most) use-cases where `dontUnpack = true`, this is not a general builder, and, most of the time, `src` points a file, more rarely, a directory of `TOML` files.
See the tests and functions for actual usage, especially `passthru.fromFile`.
2. `kalamine` only needs read access to said `TOML` files. However, I could probably do `kalamine build ./*.toml`, so maybe I should set it to `"."`.
3.
