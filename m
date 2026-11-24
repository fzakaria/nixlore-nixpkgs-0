From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Tue, 24 Nov 2026 01:54:32 +0000
Message-ID: <584346.rc4674511573@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4669500138@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4669500138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4674511573
X-GitHub-Login: ekhh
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

Added `hasReadme` and `readmeFilePath`. I noticed that some hyphenation dictionaries contain README-like content as comments and tried to extract them as well (let me know if this is a bad idea). I set `readmeFilePath` relative to the directory of the hyphenation dictionary since, in all but one case, the README file is located in the said directory. I also removed `find`; it seems to be helpful only for locating the dictionaries.
