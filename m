From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 19:31:01 +0000
Message-ID: <470774.rc2641004761@nixpkgs.nixlore.dev>
In-Reply-To: <470774.rc2638007019@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.rc2638007019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641004761
X-GitHub-Login: MattSturgeon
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

Per our discussion on Matrix, `im_` may be more suitable in this case:

- It normalises encoding, no `postFetch` hacks
- It still does URL rewrites, but this file contains no URLs

Also, if the only compression you see is gzip, you could also use `curlOpts = "--compressed"`, which tells curl to a) request gzip compression and b) decompress the response.
