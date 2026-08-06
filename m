From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Thu, 06 Aug 2026 17:10:18 +0000
Message-ID: <547258.rc3730709827@nixpkgs.nixlore.dev>
In-Reply-To: <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev> <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#discussion_r3730709827
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -95,66 +91,51 @@ def generate_query(lang: str, parser_info: dict | None, queries_set: set[str]):
> [...]
> -    except KeyError:
> -        raise ValueError(
> -            "Unexpected response from NURR:\n" + json.dumps(data, indent=2)
> +        lua_path = Path(__file__).parent / "tojson.lua"
> +        lua_output = subprocess.check_output(
> +            ["luajit", lua_path],
> +            text=True,
> +            stdin=parsers_fd,

That is an interesting way to pass a file, I like it
