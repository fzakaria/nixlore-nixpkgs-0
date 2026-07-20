From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 16:39:47 +0000
Message-ID: <543561.rc3615917391@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3613144466@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3613144466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3615917391
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -294,7 +303,17 @@ def scrape_extensions_index() -> list[dict[str, Any]]:
>  
>  
>  def fetch_extensions() -> list[dict[str, Any]]:
> -    raw_extensions = scrape_extensions_index()
> +    raw_extensions: list[dict[str, Any]] = []
> +
> +    try:
> +        with open("./extension-index.json", "r") as f:

I noticed I think we can't use `tempfile` because the nix-shell shebang changes my TMPDIR on every invocation, so I'll stick to a local cache file. I like the date in the filename tho, that's easy to rename in case the clock ticks over as well.
