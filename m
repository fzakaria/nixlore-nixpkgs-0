From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-desktop: init at 7.0.120
Date: Tue, 29 Jul 2025 17:58:03 +0000
Message-ID: <429417.rc2240568242@nixpkgs.nixlore.dev>
In-Reply-To: <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev> <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417#discussion_r2240568242
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Next generation notepad-based calculator, built with extendibility and privacy in mind";
> +    homepage = "https://github.com/aunetx/deezer-linux/";
> +    downloadPage = "https://github.com/aunetx/deezer-linux/releases";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ aunetx ];
> +    platforms = platforms.linux;
> +    mainProgram = "deezer-desktop";
> +  };

```suggestion
  meta = {
    description = "Next generation notepad-based calculator, built with extendibility and privacy in mind";
    homepage = "https://github.com/aunetx/deezer-linux/";
    downloadPage = "https://github.com/aunetx/deezer-linux/releases";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ aunetx ];
    platforms = lib.platforms.linux;
    mainProgram = "deezer-desktop";
  };
```
1. `with lib` was abused as hell in the past and is now heavily frowned upon (one of the reasons: static check breaks in `with`-ed scopes). It's still fine to use it before single lists, like `with pkgs; []` or `with lib.maintainers; []`.
2. Speaking of maintainers: you can't automagically set yourself as a maintainer like that. `lib.maintainers` attributes are variables that are populated **manually**. You must do it in a separate commit (within this PR, not in a separate one!) that **precedes** the new content
