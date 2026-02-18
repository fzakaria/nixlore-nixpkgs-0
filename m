From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse-linux: init at 2.6
Date: Wed, 18 Feb 2026 01:33:24 +0000
Message-ID: <491563.rc2819876606@nixpkgs.nixlore.dev>
In-Reply-To: <491563.patch.2a5d552fd33e@nixpkgs.nixlore.dev>
References: <491563@nixpkgs.nixlore.dev> <491563.patch.2a5d552fd33e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491563#discussion_r2819876606
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse-linux/package.nix b/pkgs/by-name/mo/morse-linux/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu99";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 morse -t "$out/bin/"
> +    install -Dm755 QSO -t "$out/bin/"
> +    install -Dm644 morse.1 -t "$out/share/man/man1/"
> +    install -Dm644 QSO.1 -t "$out/share/man/man1/"

I cant actually open `QSO.1` on my system: 

```
$ man ./result/share/man/man1/QSO.1.gz
/run/current-system/sw/bin/man: command exited with status 1: /nix/store/jyih2ab6mq0na5qwdflmfiqay39nvxll-man-db-2.13.1/libexec/man-db/zsoelim | /nix/store/jyih2ab6mq0na5qwdflmfiqay39nvxll-man-db-2.13.1/libexec/man-db/manconv -f UTF-8:ISO-8859-1 -t UTF-8//IGNORE | preconv -e UTF-8 | tbl | nroff -mandoc -rLL=254n -rLT=254n -Tutf8
```

Maybe its a me problem?
