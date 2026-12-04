From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 11:48:59 +0000
Message-ID: <597185.rc4799386698@nixpkgs.nixlore.dev>
In-Reply-To: <597185.rc4798733271@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.rc4798733271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4799386698
X-GitHub-Login: 4evy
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

I split the guard into `rex-server.sshConfig` 

It's not included in the default output or in `rex-server.terminfo`, so you can install the terminfo without picking up the guard

A future NixOS module can opt into it explicitly
