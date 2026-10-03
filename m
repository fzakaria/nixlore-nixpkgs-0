From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Sat, 03 Oct 2026 15:41:10 +0000
Message-ID: <569812.rc4173770422@nixpkgs.nixlore.dev>
In-Reply-To: <569812.r5401466443@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev> <569812.r5401466443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812#discussion_r4173770422
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>      nghttp2
>      openssl
>      re2
> -    systemd
> +    systemdLibs

fails to configure. they have a `--disable-systemd` flag but i don't know how that changes usage of libraries.

```
checking for systemd/sd-daemon.h... yes
checking for sd_listen_fds in -lsystemd-daemon... no
checking for sd_listen_fds in -lsystemd... yes
checking for libsystemd... yes
checking for systemctl... no
configure: error: systemctl not found
```
