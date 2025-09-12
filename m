From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.3.4 -> 0.4.1
Date: Fri, 12 Sep 2025 16:56:57 +0000
Message-ID: <442405.rc2344913207@nixpkgs.nixlore.dev>
In-Reply-To: <442405.patch.5127b0309bea@nixpkgs.nixlore.dev>
References: <442405@nixpkgs.nixlore.dev> <442405.patch.5127b0309bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442405#discussion_r2344913207
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -4,38 +4,58 @@
> [...]
> +    substituteInPlace package.json --replace-fail '"@lvce-editor/ripgrep": "^1.6.0",' ""
> +
> +    # Remove @lvce-editor/ripgrep dependency from packages/core/package.json
> +    substituteInPlace packages/core/package.json --replace-fail '"@lvce-editor/ripgrep": "^1.6.0",' ""
> +
> +    # Modify ripGrep.ts to use system ripgrep instead of @lvce-editor/ripgrep
> +    substituteInPlace packages/core/src/tools/ripGrep.ts \
> +      --replace-fail "import { rgPath } from '@lvce-editor/ripgrep';" "" \

`--replace-fail "import { rgPath } from '@lvce-editor/ripgrep';" "const rgPath = 'rg';"`
