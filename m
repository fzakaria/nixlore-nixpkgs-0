From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 02 Mar 2026 08:09:56 +0000
Message-ID: <452306.rc2871062602@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2871062602
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -477,7 +477,100 @@ makeScopeWithSplicing' {
> [...]
> +                  for word in $line; do
> +                    file_content+=("$word")
> +                  done
> +                done < "''${arg:1}"
> +
> +                process_stream "FILE" "''${file_content[@]}"
> +                final_args+=("@$TEMP_RSP")
> +              else

`TEMP_RSP` is shared across all `@response` arguments, and each `@...` appends new content to the same file and then adds `@$TEMP_RSP` again to `final_args`. If more than one response file is present, this causes duplicated argument expansion (the same combined file referenced multiple times). Create a fresh temp file per response file, or only append `@$TEMP_RSP` once after processing all `@...` inputs.
