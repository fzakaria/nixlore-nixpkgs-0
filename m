From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Thu, 16 Jul 2026 03:09:26 +0000
Message-ID: <542443.rc3592353732@nixpkgs.nixlore.dev>
In-Reply-To: <542443.patch.835a38402866@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.patch.835a38402866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3592353732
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

I'm really unsure about these five lines. This is the only way I've found to correctly ensure the location of the keymap(s) `TOML` to work from, when `src` doesn't directly point at them.

I was told on matrix that this should be better part of a phase; but which phase ?
