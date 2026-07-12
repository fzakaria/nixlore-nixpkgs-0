From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossmacro-daemon: 1.2.1 -> 1.3.1
Date: Sun, 12 Jul 2026 00:24:41 +0000
Message-ID: <539403.rc3565317320@nixpkgs.nixlore.dev>
In-Reply-To: <539403.rc3552577563@nixpkgs.nixlore.dev>
References: <539403@nixpkgs.nixlore.dev> <539403.rc3552577563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539403#discussion_r3565317320
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossmacro-daemon/package.nix b/pkgs/by-name/cr/crossmacro-daemon/package.nix
> @@ -54,7 +63,9 @@ buildDotnetModule rec {
>        $out/share/polkit-1/rules.d/50-crossmacro.rules
>    ''
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
> -    patchelf --add-needed libsystemd.so.0 $out/lib/crossmacro-daemon/CrossMacro.Daemon
> +    if [ -f $out/lib/crossmacro-daemon/CrossMacro.Daemon ]; then

Actually, it was unnecessary, so I deleted it
