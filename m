From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 12:17:37 +0000
Message-ID: <597185.rc4799673309@nixpkgs.nixlore.dev>
In-Reply-To: <597185.rc4799537506@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.rc4799537506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4799673309
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-server/terminfo.nix b/pkgs/by-name/re/rex-server/terminfo.nix
> @@ -0,0 +1,29 @@
> [...]
> +        ''
> +          # Cross builds cannot run the target CLI; use its pinned release entry
> +          entry=rex/xterm-rex.bin
> +        ''
> +    }
> +    for name in x/xterm-rex 78/xterm-rex r/rex 72/rex; do
> +      install -Dm644 "$entry" "$terminfo/share/terminfo/$name"
> +    done

I dropped the 4 explicit installs. Native builds now let `tic` write straight to the output, and the test checks that `infocmp` finds both `xterm-rex` and `rex`

On my Mac, Nix's `tic` wrote `72/` and `78/`, and `/usr/bin/infocmp` found both names

`infocmp` couldn't find `xterm-rex` in a letter only database, tho, so the Darwin build still adds hex symlinks if `tic` writes letter paths
