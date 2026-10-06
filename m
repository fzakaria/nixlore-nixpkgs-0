From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosh: init at 0.4.0
Date: Tue, 06 Oct 2026 14:32:59 +0000
Message-ID: <568314.rc4196585671@nixpkgs.nixlore.dev>
In-Reply-To: <568314.rc4187482375@nixpkgs.nixlore.dev>
References: <568314@nixpkgs.nixlore.dev> <568314.rc4187482375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568314#discussion_r4196585671
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  # • /etc/resolv.conf (VM::new panics without)
> +  # • PostgreSQL/MySQL services for some DB tests
> +  doCheck = false;
> +
> +  postInstall = ''
> +    make install prefix="$out"
> +    mkdir -p "$doc/share/cosh"
> +    cp -Tr doc/ "$doc/share/cosh"

So so you can just copy over the target destination rather than needing to copy things into the target
