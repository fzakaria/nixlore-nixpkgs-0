From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.sources: small performance improvements
Date: Mon, 29 Jun 2026 10:28:58 +0000
Message-ID: <536129.rc3490999366@nixpkgs.nixlore.dev>
In-Reply-To: <536129.patch.14234b49baef@nixpkgs.nixlore.dev>
References: <536129@nixpkgs.nixlore.dev> <536129.patch.14234b49baef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536129#discussion_r3490999366
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -62,17 +77,15 @@ let
>        )
>        ||
>          # Filter out editor backup / swap files.
> -        lib.hasSuffix "~" baseName
> +        hasHomeDirSuffix baseName

These are [emacs backup files](https://www.gnu.org/software/emacs/manual/html_node/emacs/Backup-Names.html#Backup-Names), nothing to do with home directories :)


```suggestion
        hasEmacsBackupFileSuffix baseName
```
