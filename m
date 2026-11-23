From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Mon, 23 Nov 2026 17:32:27 +0000
Message-ID: <584346.rc4669500138@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4669500138
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> +          exit 2
>          fi
> +        if [ -z "$README_FILE_PATH" ]; then
> +          # Fallback to the language README if the hyphenation-specific one was not found.
> +          README_FILE_PATH="$(find "$src" -name "README_${readmeFilename}.txt" -print -quit 2>/dev/null)"
> +          if [ -z "$README_FILE_PATH" ]; then
> +            # At this stage, we try using the `readmeFilename` as is; few would require this treatment.
> +            README_FILE_PATH="$(find "$src" -type f -path "*/${readmeFilename}" -print -quit 2>/dev/null)"

Because of the glob, this is now kinda flaky in which order it finds a README. `*/README` could resolve to three candidates. It also seems to me that for the ones where `readmeFilename` is "README" and they reach this part of the code, non of the three README files are actually relevant for that language.

If a language has no README in the repo, let's just skip it. 

My suggestion would be to have it either auto-detect based on the logic at the top or otherwise use an explicit path.

So overall:
- `README_FILE_PATH="$(find "$src" -name "README_hyph_${dictFilename}.txt" -print -quit 2>/dev/null)"`
- The `readmeFilename` argument disappears.
- Two new arguments: `hasReadme` (defaults to true, if false, no README is added, and no checks are done), `readmePath`, used as as fallback if `$README_FILE_PATH` is also not found. Relative to `$src` and if also not found: error

OR alternatively we could use the root README for all dicts without a README (set this as `readmePath` then, and then we don't need `hasReadme`). Both would be fine with me.

I would also like a more elegant solution that auto-detects everything, but if the situation upstream is this messy, we shouldn't try to do miracles.
