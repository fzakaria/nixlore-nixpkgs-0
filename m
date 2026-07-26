From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sun, 26 Jul 2026 19:10:38 +0000
Message-ID: <545524.rc3653218791@nixpkgs.nixlore.dev>
In-Reply-To: <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev> <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#discussion_r3653218791
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindwtr/package.nix b/pkgs/by-name/mi/mindwtr/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +      "GIT_PROXY_COMMAND"
> +      "SOCKS_SERVER"
> +    ];
> +
> +    buildPhase = ''
> +      export HOME=$TMPDIR
> +      export BUN_INSTALL_CACHE_DIR=$TMPDIR/bun-cache
> +      bun install --frozen-lockfile --no-progress --ignore-scripts

Add `--cpu="*" --os="*"` to `bun install`. Otherwise if there are any platform-specific dependencies, the `outputHash` will be implicitly tied to the build platform.
