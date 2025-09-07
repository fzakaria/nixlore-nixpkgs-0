From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Sun, 07 Sep 2025 15:32:30 +0000
Message-ID: <440688.rc2328731780@nixpkgs.nixlore.dev>
In-Reply-To: <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev> <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#discussion_r2328731780
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorize-pinyin/default.nix b/pkgs/development/python-modules/colorize-pinyin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "search for chinese pinyin and wrap it with HTML.";
> +    homepage = "https://pypi.org/project/colorize-pinyin/";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ jakobgetz ];
> +    mainProgram = "colorize_pinyin";
> +  };

```suggestion
  meta = {
    description = "search for chinese pinyin and wrap it with HTML.";
    homepage = "https://pypi.org/project/colorize-pinyin/";
    license = lib.licenses.wtfpl;
    maintainers = with lib.maintainers; [ jakobgetz ];
    mainProgram = "colorize_pinyin";
  };
```
`with` before attrsets (especially `with lib`) was abused to death in the past and is now frowned upon
