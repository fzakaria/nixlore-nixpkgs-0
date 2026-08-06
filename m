From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Thu, 06 Aug 2026 17:45:21 +0000
Message-ID: <547258.rc3730897588@nixpkgs.nixlore.dev>
In-Reply-To: <547258.rc3730699189@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev> <547258.rc3730699189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#discussion_r3730897588
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -95,66 +91,51 @@ def generate_query(lang: str, parser_info: dict | None, queries_set: set[str]):
> [...]
> -        log.warning("No GITHUB_TOKEN found. GitHub API requests may be rate-limited.")
> -
> -    response = requests.get(NURR_JSON_URL, headers=headers, timeout=30)
> -    response.raise_for_status()
> -    data = response.json()
> +def fetch_pinned_parsers():
> +    """Fetch the parser information from vimPlugins.nvim-treesitter"""
> +    parsers_path = Path(os.environ["NVIM_TREESITTER"]) / NVIM_TREESITTER_PARSERS_PATH

I changed the path to an argument that gets passed around (so the plugin updater can set it too) and read the environment in the `if __name__ == "__main__"` block.
