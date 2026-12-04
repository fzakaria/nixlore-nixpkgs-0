From: "nihaals" <nihaals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 10:44:22 +0000
Message-ID: <597185.rc4798733271@nixpkgs.nixlore.dev>
In-Reply-To: <597185@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4798733271
X-GitHub-Login: nihaals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-terminfo/package.nix b/pkgs/by-name/re/rex-terminfo/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook preInstall
> +
> +    # Ship both ncurses directory layouts for case-sensitive and insensitive filesystems
> +    for entry in x/xterm-rex 78/xterm-rex r/rex 72/rex; do
> +      install -Dm644 xterm-rex.bin "$out/share/terminfo/$entry"
> +    done
> +    # Leave the OpenSSH include opt-in
> +    install -Dm644 50-rex.conf "$out/share/rex/ssh_config.d/50-rex.conf"

The SSH guard is only intended for use with the server (including the bundled one with the client), but using the terminfo is useful even if you're not using a remote Rex server and just doing SSH.

For my personal package I omitted it entirely because I didn't need it (it's part of why I made my own package instead of using the official one) and would want a way to do that when migrating from my own package. Just like the terminfo, the CLI can also generate this file if you want to drop using anything other than the binary.

Maybe it should be part of its own output that the future NixOS module can use? Since there's not much point creating it if it's not going to be included and that can be grouped together.
