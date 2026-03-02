From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 02 Mar 2026 08:09:56 +0000
Message-ID: <452306.rc2871062584@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2871062584
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -477,7 +477,100 @@ makeScopeWithSplicing' {
> [...]
> +              if [[ "$arg" == @* ]]; then
> +                [ -z "$TEMP_RSP" ] && TEMP_RSP=$(mktemp /tmp/flang_args.XXXXXX.rsp)
> +
> +                declare -a file_content=()
> +                while IFS= read -r line || [ -n "$line" ]; do
> +                  for word in $line; do
> +                    file_content+=("$word")
> +                  done

The response-file parsing splits each line with `for word in $line; do ...`, which does not preserve the escaping/quoting produced by cc-wrapper (`printf %q`) and will mis-tokenize args containing spaces, backslashes, quotes, etc. Consider treating the response file as a sequence of already-escaped tokens (one per line in cc-wrapper’s case) and avoid shell word-splitting; otherwise implement a response-file tokenizer compatible with clang’s semantics before filtering/re-emitting args.
```suggestion
                  # Each line in the response file is a single %q-escaped token
                  file_content+=("$line")
```
