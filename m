From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 04:18:39 +0000
Message-ID: <591571.c7074102286@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7074102286
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you are understanding the purpose of this pull request or the part of the `tree-sitter` program interface this relates to. `tree-sitter` has a `build` subcommand which builds grammars. This is separate from building grammars in a Nix environment. This `build` subcommand also supports building grammars to wasm with a `--wasm` option. This pull request is fixing support for another subcommand of `tree-sitter`, `playground`, which requires building the local grammar into a wasm file first (e.g. `tree-sitter-yaml.wasm`) so it can be served on a local playground website—this second subcommand requires the first (`build`) with `--wasm` to be working. I still don't understand how what you are proposing is an alternative to fixing the behavior of this command.
