From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: lib usage improvements - prefer more specialized functions over folds
Date: Sun, 18 Jan 2026 13:37:27 +0000
Message-ID: <455792.rc2702419974@nixpkgs.nixlore.dev>
In-Reply-To: <455792.patch.991a1aefce58@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev> <455792.patch.991a1aefce58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792#discussion_r2702419974
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/testing/tap-support.nix b/pkgs/development/ruby-modules/testing/tap-support.nix
> @@ -21,7 +21,7 @@ in
>      ''
>        TAP version 13
>        1..${toString (length reports)}''
> -    + (foldl' (l: r: l + "\n" + r) "" (map testLine (withIndexes reports)))
> +    + (concatStringsSep "\n" (map testLine (withIndexes reports)))

This removes the leading newline, so it will be joined by the previous line:
```console
nix-repl> (''
            TAP version 13
            1..10''
          + (lib.foldl' (l: r: l + "\n" + r) "" [ "foo" "bar" ]))
"TAP version 13\n1..10\nfoo\nbar"

nix-repl> (''
            TAP version 13
            1..10''
          + (lib.concatStringsSep "\n" [ "foo" "bar" ]))
"TAP version 13\n1..10foo\nbar"
```
