From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Sun, 22 Nov 2026 05:21:15 +0000
Message-ID: <584346.rc4656801112@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4644717867@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4644717867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4656801112
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
> @@ -1,666 +1,533 @@
> [...]
> -          install -m644 "${readmeFilePath}" "$out/share/doc/${pname}.txt"
> +
> +        # Dictionary files relocate to unpredictable places with each release;
> +        # these simplify maintenance.
> +        declare DICT_FILE_PATH="$(find "$src" -name "hyph_${dictFilename}.dic" -print -quit 2>/dev/null)"
> +        declare README_FILE_PATH="$(find "$src" -name "README_hyph_${dictFilename}.txt" -print -quit 2>/dev/null)"
> +
> +        install -Dm644 "$DICT_FILE_PATH" "$out/share/hyphen/$(basename "$DICT_FILE_PATH")"

I added a few checks for the two variables and ensured that every dictionary has its own README in the `doc` directory. For languages without any such file, I used instead the `README` file at the parent directory; I presumed that those may be internally sourced and considered a part of the whole package.
