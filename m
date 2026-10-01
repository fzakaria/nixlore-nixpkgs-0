From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 08:37:16 +0000
Message-ID: <567803.rc4153422635@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4147655632@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4147655632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4153422635
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -30,55 +33,38 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
> -```ShellSession
> -$ cd /path/to/nixpkgs
> -$ nix-build doc
> -```
> +The Nixpkgs manual is rendered by [nixos-render-docs](https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/ni/nixos-render-docs/) (sometimes abbreviated `nrd`)
>  
> -If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
> +Its index is [`nav.json`](https://github.com/NixOS/nixpkgs/blob/master/doc/nav.json).

It seems like even different lines in markdown will render to the same line; there's an example [in this section](https://github.com/NixOS/nixpkgs/tree/master/doc#anchors) whose source is

```md
[...]
Explicitly defined **anchors** on headings, to allow linking to sections.
These should be always used, to ensure the anchors can be linked even when the heading text changes, and to prevent conflicts between [automatically assigned identifiers](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/auto_identifiers.md).
```

I believe that to have a sentence per line, it must be enforced with a paragraph break _in the source markdown file_. Would you agree?
