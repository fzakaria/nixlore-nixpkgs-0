From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Mon, 28 Jul 2025 17:23:00 +0000
Message-ID: <428701.rc2237357467@nixpkgs.nixlore.dev>
In-Reply-To: <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2237357467
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    (
> +      cd test
> +      export PLAIN=1 NOCOLOR=1 EDITOR=vi
> +      cp $out/bin/.kanban-wrapped $TMP/.kanban-wrapped
> +      cp $out/bin/kanban $TMP/kanban
> +      substituteInPlace $TMP/.kanban-wrapped --replace-fail " | more" ""
> +      substituteInPlace $TMP/kanban \
> +        --replace-fail "$(grep -o '/nix.*kanban-wrapped' $TMP/kanban)" "$TMP/.kanban-wrapped"

These can be eliminated if `more` pager isn't used when printing the usage, in kanban.
what do you think @coderofsalvation?
