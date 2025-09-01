From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Mon, 01 Sep 2025 11:46:37 +0000
Message-ID: <439007.rc2313733477@nixpkgs.nixlore.dev>
In-Reply-To: <439007.rc2313431547@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev> <439007.rc2313431547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#discussion_r2313733477
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/update.sh b/pkgs/development/compilers/chicken/5/update.sh
> @@ -1,10 +1,9 @@
> [...]
> -#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken
> +#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken nix-prefetch-git jq
>  
>  setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/5/"
> -cd $(nix-prefetch-url \
> -     'https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git;a=snapshot;h=master;sf=tgz' \
> -     --name chicken-eggs-5-latest --unpack --print-path | tail -1)
> +cd $(nix-prefetch-git --deepClone --quiet \

I get `fatal: dumb http transport does not support shallow capabilities` when I try to shallow clone that repository. It seems the server does not support that.
