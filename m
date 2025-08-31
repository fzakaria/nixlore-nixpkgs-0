From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Sun, 31 Aug 2025 19:22:53 +0000
Message-ID: <438978.rc2312596712@nixpkgs.nixlore.dev>
In-Reply-To: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2312596712
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://www.eiffel.com/eiffelstudio/";
> +    description = "IDE for one programming language, Eiffel.";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ aceroph ];
> +    mainProgram = "estudio";
> +  };

```suggestion
  meta = {
    homepage = "https://www.eiffel.com/eiffelstudio/";
    description = "IDE for one programming language, Eiffel";
    license = licenses.gpl2;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ aceroph ];
    mainProgram = "estudio";
  };
```
1. `with` (and `with lib` in particular) before attrsets was abused to death in the past and is now frowned upon. `with` before single collections (like lists) is fine. 
2. `meta.description` should not end with punctuation 
3. [not reflected in the suggestion above] `licenses.gpl2` (and also gpl3 and their Affero and Lesser variants) (Nixpkgs variables, not the licenses themselves) are deprecated, now you must specify whether the project is licensed with GPL-2.0-only or GPL-2.0-or-later (`gpl2Only` vs `gpl2Plus` respectively)
