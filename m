From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sun, 14 Dec 2025 19:29:29 +0000
Message-ID: <470251.rc2617423625@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2616427030@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2616427030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2617423625
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -294,7 +366,49 @@ def normalized_name(self) -> str:
> [...]
> +        return f"{tag_part}-unstable-{date_str}"
> +
> +    @staticmethod
> +    def _strip_tag_prefix(tag: str) -> str:
> +        version_pattern = re.compile(
> +            r"^[a-zA-Z-]*"  # Optional prefix (v, V, release-, etc.)
> +            r"(\d+(?:\.\d+)*"  # Major.minor.patch - at least one number
> +            r"(?:-[a-zA-Z]+\d*)?)"  # Optional: -alpha, -beta, -rc1

Been playing around with it and it hasn't simplified much, atm with how i've been testing / checking. There are a LOT of edge cases with how everyone does their tagging and versioning. I guess it depends on how much we care about how accurate the naming is... I started going down a rabbit hole when spot checking all the different plugins and whether a version matched what I would expect vs what was grabbed and ended up having to include more logic. 

I have a test file i've been using of the plugins with weird ege cases: 
```csv
repo,branch,alias
https://github.com/euclidianAce/BetterLua.vim/,,
https://github.com/vim-scripts/BufOnly.vim/,,
https://github.com/jackMort/ChatGPT.nvim/,HEAD,
https://github.com/vim-scripts/DoxygenToolkit.vim/,,
https://github.com/ionide/Ionide-vim/,HEAD,
https://github.com/vim-scripts/align/,,
https://github.com/dundalek/bloat.nvim/,,
https://github.com/bullets-vim/bullets.vim/,,
https://github.com/rhysd/clever-f.vim/,,
https://github.com/doki-theme/doki-theme-vim/,,
https://github.com/gregsexton/gitv/,,
https://github.com/Godbolt-org/compiler-explorer.nvim/,,godbolt-nvim
https://github.com/scalameta/nvim-metals/,,
https://github.com/lifepillar/pgsql.vim/,,
https://github.com/axieax/urlview.nvim/,,
https://github.com/esmuellert/vscode-diff.nvim/,,
```
