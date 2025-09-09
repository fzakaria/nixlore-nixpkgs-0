From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 03:31:56 +0000
Message-ID: <441029.rc2331914740@nixpkgs.nixlore.dev>
In-Reply-To: <441029.rc2331833880@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.rc2331833880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2331914740
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    pyradios_1-0-2
> +    zenlog
> +    requests-cache
> +    rich
> +    pick
> +  ];
> +
> +  meta = with lib; {

That results in build errors like;

```
       error: undefined variable 'maintainers'
       at /home/s0ands0/git/hub/NixOS/nixpkgs_nixos-unstable_radio-active/pkgs/by-name/ra/radio-active/package.nix:71:28:
           70|         license = licenses.gpl3Only;
           71|         maintainers = with maintainers; [
             |                            ^
           72|           S0AndS0
```

...  because lines `70` and `71` make use of `lib` stuff.

I could bring those dependencies up to the `let`/`in` scope if that'd be better, I kinda based this off of other source code examples in the `pythonPackages` set.
