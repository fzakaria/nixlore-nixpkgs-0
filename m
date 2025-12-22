From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 13:03:56 +0000
Message-ID: <470774.rc2639819636@nixpkgs.nixlore.dev>
In-Reply-To: <470774.rc2638007019@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.rc2638007019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2639819636
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -232,14 +217,17 @@ let
> [...]
>      stripRoot = false;
>    };
>  
>    brokenPlugins = fetchurl {
> -    url = "https://web.archive.org/web/20250509141038/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
> -    hash = "sha256-FzYANZSTasCdVEu9jLF1+2PEH8SadUddaIaec5vhKH8=";
> +    url = "https://web.archive.org/web/20251129133142/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
> +    hash = "sha256-PUnSxLFkavhwrWNGyZmpy9IrKZ7F1TBeXqiB5VcM5tE=";

Squashed that into an earlier commit.
Unfortunately I had to do some dark magic with `postFetch` to make it work:
```nix
  brokenPlugins = fetchurl {
    url = "https://web.archive.org/web/20251129133142id_/https://downloads.marketplace.jetbrains.com/files/brokenPlugins.json";
    hash = "sha256-KIJBagVv//D9YKwaWv76bUZp3gU2Q8aeFfEIzkR7jn4=";
    # raw (_id) Wayback Machine mode doesn't pass compression headers, so curl doesn't decompress the gzip response
    postFetch = ''
      mv $out $TMPDIR/response.gz
      gzip -cd $TMPDIR/response.gz > $out
    '';
  };
```
