From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Sun, 22 Nov 2026 05:23:33 +0000
Message-ID: <584346.rc4656806746@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4644626796@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4644626796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4656806746
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
> @@ -1,666 +1,533 @@
> [...]
> -        # docs
> -        if [ -n "${readmeFilePath}" ]; then
> -          install -dm755 "$out/share/doc/"
> -          install -m644 "${readmeFilePath}" "$out/share/doc/${pname}.txt"
> +
> +        # Dictionary files relocate to unpredictable places with each release;
> +        # these simplify maintenance.
> +        declare DICT_FILE_PATH="$(find "$src" -name "hyph_${dictFilename}.dic" -print -quit 2>/dev/null)"

Apologies. I have removed them. I am not familiar with `bash` and got the wrong idea after reading a few Stack Overflow posts.
