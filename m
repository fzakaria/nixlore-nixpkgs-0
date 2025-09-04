From: "kqr" <kqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] le: init at 1.16.8
Date: Thu, 04 Sep 2025 09:52:09 +0000
Message-ID: <439801.rc2321480558@nixpkgs.nixlore.dev>
In-Reply-To: <439801.patch.dde6ae88c4c1@nixpkgs.nixlore.dev>
References: <439801@nixpkgs.nixlore.dev> <439801.patch.dde6ae88c4c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439801#discussion_r2321480558
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/le/package.nix b/pkgs/by-name/le/le/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  configurePhase = ''
> +    ./autogen.sh \
> +        --with-curses-include=${ncurses.dev}/include \
> +        --with-curses-lib=${ncurses}/lib \
> +        --prefix=$out
> +  '';
> +
> +  meta = with lib; {

Removing `with lib` in favour of explicit mention of the parts of `lib` that are used, as per a comment in sibling PR #440047.
