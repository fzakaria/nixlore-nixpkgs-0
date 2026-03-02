From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 02 Mar 2026 08:09:56 +0000
Message-ID: <452306.rc2871062619@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2871062619
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -477,7 +477,100 @@ makeScopeWithSplicing' {
> [...]
> +            trap cleanup EXIT
> +            emit() {
> +              local mode="$1"
> +              local val="$2"
> +              if [[ "$mode" == "CLI" ]]; then
> +                final_args+=("$val")
> +              else
> +                echo "$val" >> "$TEMP_RSP"

When writing filtered args back into the temporary response file, `echo` can reinterpret backslash escapes and is sensitive to values like `-n` depending on the shell’s `echo` implementation. Use `printf '%s\n' "$val"` (or equivalent) to ensure arguments are re-emitted byte-for-byte.
```suggestion
                printf '%s\n' "$val" >> "$TEMP_RSP"
```
