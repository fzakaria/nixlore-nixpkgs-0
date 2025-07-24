From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 16:18:09 +0000
Message-ID: <426763.rc2228972932@nixpkgs.nixlore.dev>
In-Reply-To: <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev> <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#discussion_r2228972932
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/proxy-hook.sh b/pkgs/by-name/to/tor/proxy-hook.sh
> @@ -0,0 +1,19 @@
> [...]
> +
> +    exec {tor_fd}< <(@tor@/bin/tor --DataDirectory "$NIX_BUILD_TOP/.tor" --SocksPort "$torPort")
> +    exitHooks+=("kill '$!'")
> +
> +    # Wait for Tor to start
> +    read < <(<&$tor_fd- @coreutils@/bin/tee /dev/fd/2 | @gnugrep@/bin/grep -m 1 -F 'Bootstrapped 100% (done): Done')
> +
> +    export ALL_PROXY="socks5h://localhost$torSocket"

I think it's fine to override whatever might previously have been set in `$ALL_PROXY`.
