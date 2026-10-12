From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.plocate: fix build
Date: Mon, 12 Oct 2026 00:23:28 +0000
Message-ID: <572548.rc4243853904@nixpkgs.nixlore.dev>
In-Reply-To: <572548.patch.fc351c22647d@nixpkgs.nixlore.dev>
References: <572548@nixpkgs.nixlore.dev> <572548.patch.fc351c22647d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572548#discussion_r4243853904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
> @@ -22,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      sed -i meson.build \
>        -e '/mkdir\.sh/d'
> +  ''
> +  # musl's <sys/stat.h> (pulled in via <liburing.h>) defines struct statx,
> +  # clashing with the <linux/stat.h> include.
> +  + lib.optionalString stdenv.hostPlatform.isMusl ''
> +    substituteInPlace io_uring_engine.h \
> +      --replace-fail '#include <linux/stat.h>' ""

Can you send upstream a mail to include this? Thanks
