From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Fri, 20 Nov 2026 16:08:09 +0000
Message-ID: <584346.rc4644717867@nixpkgs.nixlore.dev>
In-Reply-To: <584346.r5995551597@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.r5995551597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4644717867
X-GitHub-Login: theCapypara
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

We should add a check here to see if the two variables are actually populated (= a file was found) and if not throw a useful error. Relying on install failing is a bit sketchy IMO.
