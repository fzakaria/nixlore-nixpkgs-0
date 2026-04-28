From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: 0.16.2 -> 0.17.0
Date: Tue, 28 Apr 2026 08:56:22 +0000
Message-ID: <510665.c4333768758@nixpkgs.nixlore.dev>
In-Reply-To: <510665@nixpkgs.nixlore.dev>
References: <510665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510665#issuecomment-4333768758
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change broke `go.tests` eval in `master`:
>
> ```
> $ nix build --no-link -f. go.tests
> error:
>        … while evaluating the attribute 'athens'
>          at pkgs/development/compilers/go/tests.nix:27:3:
>            26|   };
>            27|   athens = testers.testVersion { package = athens'; };
>              |   ^
>            28| }
> 
>        … while evaluating the 'name' attribute of a derivation
> 
>        … while evaluating a branch condition
>          at lib/strings.nix:2903:5:
>          2902|     # First detect the common case of already valid strings, to speed those up
>          2903|     if stringLength string <= 207 && okRegex string != null then
>              |     ^
>          2904|       unsafeDiscardStringContext string
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: function 'anonymous lambda' called with unexpected argument 'buildGoModule'
>        at pkgs/by-name/at/athens/package.nix:1:1:
>             1| {
>              | ^
>             2|   lib,
> ```
yuck
