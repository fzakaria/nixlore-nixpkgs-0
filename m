From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: fix build failed
Date: Fri, 12 Sep 2025 15:32:57 +0000
Message-ID: <442302.rc2344625115@nixpkgs.nixlore.dev>
In-Reply-To: <442302.rc2344102342@nixpkgs.nixlore.dev>
References: <442302@nixpkgs.nixlore.dev> <442302.rc2344102342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442302#discussion_r2344625115
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
> @@ -160,11 +162,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      gettext
> +    autoconf
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux (
>      with xorg;
>      [
>        fontutil
> +      automake

Thanks for pointing this out.
I kept automake inside the Linux-specific block because it’s only actually used when building Xvnc (via autoreconf) on Linux. On Darwin that code path isn’t run, so I avoided adding an unnecessary dependency there.

That said, if you think it reads more clearly to keep it next to autoconf, I can move it up.
