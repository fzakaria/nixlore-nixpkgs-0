From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 16:16:53 +0000
Message-ID: <426763.rc2228970228@nixpkgs.nixlore.dev>
In-Reply-To: <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev> <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#discussion_r2228970228
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/proxy-hook.sh b/pkgs/by-name/to/tor/proxy-hook.sh
> @@ -0,0 +1,19 @@
> +_setupTorProxy(){
> +    local torSocket=$NIX_BUILD_TOP/.tor.sock
> +    local torPort=unix:$torSocket
> +
> +    exec {tor_fd}< <(@tor@/bin/tor --DataDirectory "$NIX_BUILD_TOP/.tor" --SocksPort "$torPort")

```suggestion
    exec {tor_fd}< <(@tor@ --DataDirectory "$NIX_BUILD_TOP/.tor" --SocksPort "$torPort")
```
