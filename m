From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Sat, 21 Mar 2026 23:09:30 +0000
Message-ID: <501068.rc2970493466@nixpkgs.nixlore.dev>
In-Reply-To: <501068.rc2970383829@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev> <501068.rc2970383829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#discussion_r2970493466
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rizu/package.nix b/pkgs/by-name/ri/rizu/package.nix
> @@ -0,0 +1,346 @@
> [...]
> +
> +    find -type f \( -name '*.c' -o -name '*.lua' -o -name '*.sql' \) -exec cp -a --parents {} $phome \;
> +    cp -a -r userdata resources $phome
> +
> +    makeWrapper ${lib.getExe finalAttrs.passthru.love} $out/bin/rizu \
> +      --add-flags $phome \
> +      --add-flags --fused \
> +      --prefix LUA_CPATH ";" "${

I tried `love.override { luajit = luajit.withPackages (ps: [ xxx ]); }`, and it does not work.
