From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 16:18:29 +0000
Message-ID: <426763.rc2228973871@nixpkgs.nixlore.dev>
In-Reply-To: <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev> <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#discussion_r2228973871
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/proxy-hook.sh b/pkgs/by-name/to/tor/proxy-hook.sh
> @@ -0,0 +1,19 @@
> [...]
> +    read < <(<&$tor_fd- @coreutils@/bin/tee /dev/fd/2 | @gnugrep@/bin/grep -m 1 -F 'Bootstrapped 100% (done): Done')
> +
> +    export ALL_PROXY="socks5h://localhost$torSocket"
> +
> +    # A Git repository may have submodules that fetch from clearnet URLs, so
> +    # for better performance, use Tor only for onion addresses. (fetchgit
> +    # doesn't respect ALL_PROXY, so this doesn't conflict.)
> +    export FETCHGIT_HTTP_PROXIES="http://*.onion $ALL_PROXY"

Same with overriding what previously was in `$FETCHGIT_HTTP_PROXIES`; does `http` also cover `https`?
