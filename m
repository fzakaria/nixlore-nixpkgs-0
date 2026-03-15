From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 15 Mar 2026 15:05:06 +0000
Message-ID: <494568.rc2936866035@nixpkgs.nixlore.dev>
In-Reply-To: <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2936866035
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +  preConfigure = ''
> +    # Copy LuaJIT to writable location for in-source build
> +    cp -r ${luajit-src} $TMPDIR/luajit
> +    chmod -R u+w $TMPDIR/luajit
> +    # LuaJIT defaults to gcc, which may be unavailable (e.g. Darwin stdenv).
> +    substituteInPlace $TMPDIR/luajit/src/Makefile \
> +      --replace-fail "DEFAULT_CC = gcc" "DEFAULT_CC = cc"
> +    cmakeFlagsArray+=("-DFETCHCONTENT_SOURCE_DIR_LUAJIT=$TMPDIR/luajit")

Do we have to vendor this?
