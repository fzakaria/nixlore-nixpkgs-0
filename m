From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Tue, 01 Sep 2026 21:28:08 +0000
Message-ID: <552696.rc3908597267@nixpkgs.nixlore.dev>
In-Reply-To: <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3908597267
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -1,122 +1,127 @@
> [...]
> +  ++ lib.optional includeRustBackend finalAttrs.passthru.dirsearch-native
> +  ++ lib.optional includeMysqlBackend mysql-connector-python
> +  ++ lib.optional includePostgresqlBackend psycopg
> +  ++ [ ];
>  
> -  # the library files get installed in the wrong location
> -  # and dirsearch.py, __init__.py and db/ are missing
> +  # remove dirsearch-build-native thingy

The comment is redundant: it's clear from the code what is done. What is not immediately clear is WHY it's done - you could reword the comment to cover that, maybe.
