From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not skip packages with excluded transitive imports
Date: Sun, 25 Oct 2026 17:00:56 +0000
Message-ID: <578530.rc4371614334@nixpkgs.nixlore.dev>
In-Reply-To: <578530.rc4371349441@nixpkgs.nixlore.dev>
References: <578530@nixpkgs.nixlore.dev> <578530.rc4371349441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530#discussion_r4371614334
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -307,7 +307,13 @@ lib.extendMkDerivation {
> [...]
>                  if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
> -                  if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
> +                  # Skip `$dir` only if it has no Go files for this platform.
> +                  # A transitive import with no Go files is an error.
> +                  local absDir
> +                  absDir="$(cd "$dir" 2>/dev/null && pwd)"
> +                  if ! echo "$OUT" \
> +                    | sed -nE 's/.*(no( buildable| non-test)?|build constraints exclude all) Go (source )?files in //p' \

some directories have no files for the current platform, e.g. just `_windows.go` / `_test.go` files.

the check here was skipping out on such log mentions of no go files, while now it ensures those mentions actually pertain to the directory of our package.
