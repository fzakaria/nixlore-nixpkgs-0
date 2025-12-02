From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Tue, 02 Dec 2025 07:20:57 +0000
Message-ID: <455933.rc2579948813@nixpkgs.nixlore.dev>
In-Reply-To: <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2579948813
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,30 +8,41 @@
> [...]
>    dontBuild = true;
> -
> -  installPhase = ''
> -    runHook preInstall
> -    install -D jj-fzf $out/bin/jj-fzf
> -    substituteInPlace $out/bin/jj-fzf \
> -      --replace-fail "/usr/bin/env bash" "${lib.getExe bashInteractive}"
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```

This is better
