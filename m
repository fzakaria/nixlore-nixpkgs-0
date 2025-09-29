From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 13:02:26 +0000
Message-ID: <443738.rc2387880971@nixpkgs.nixlore.dev>
In-Reply-To: <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2387880971
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +      --usrsbindir=/bin \
> +      --libexecdir=/libexec \
> +      --includedir=/include \
> +      --lib64dir=/lib
> +
> +    mkdir -p $dev/lib
> +    mv -v $out/include $dev
> +    mv -v $out/lib/*.a $dev/lib

Why are these static libraries moved to the `dev` output and not `lib`? I'm pretty sure `lib` is the standard place.

Note that if this is changed, tcpdirect also needs to be updated accordingly.
