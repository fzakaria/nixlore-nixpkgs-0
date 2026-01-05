From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auto-multiple-choice: fix dependencies and $TEXINPUTS
Date: Mon, 05 Jan 2026 12:55:17 +0000
Message-ID: <476948.rc2661404846@nixpkgs.nixlore.dev>
In-Reply-To: <476948.rc2661370003@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev> <476948.rc2661370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948#discussion_r2661404846
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
> @@ -122,23 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    LocaleGettext
> -    PerlMagick
> -    TextCSV
> -    XMLParser
> -    XMLSimple
> -    XMLWriter
> -  ]);
> +  ++ ([ perlPackages.perl ] ++ perlDeps);

It doesn't seem so, at least the main auto-multiple-choice executable is a normal perl script (wrapped in a binary by Nix):

```
$ strace -e fork,execve -f =auto-multiple-choice
execve("/run/current-system/sw/bin/auto-multiple-choice", ["/run/current-system/sw/bin/auto-"...], 0x7ffe467fd6a8 /* 126 vars */) = 0
execve("/nix/store/hi32v2kv0brf91jqbjm9fflz9if0qsmn-auto-multiple-choice-1.7.0/bin/.auto-multiple-choice-wrapped_", ["/run/current-system/sw/bin/auto-"...], 0x55f95f217810 /* 129 vars */) = 0
execve("/nix/store/hi32v2kv0brf91jqbjm9fflz9if0qsmn-auto-multiple-choice-1.7.0/bin/.auto-multiple-choice-wrapped", ["/run/current-system/sw/bin/auto-"...], 0x7ffcaf9691a8 /* 129 vars */) = 0
execve("/nix/store/h2jsb5i4yfblr2f3ac2c7zpmlmj7zjym-perl-5.40.0/bin/perl", ["/nix/store/h2jsb5i4yfblr2f3ac2c7"..., "/nix/store/hi32v2kv0brf91jqbjm9f"..., "--class", "auto-multiple-choice", "--name", "auto-multiple-choice"], 0x56313e9704f0 /* 130 vars */) = 0
...
```

There are auxiliary executable files, but they don't link against perl:

```
$ ldd /nix/store/hi32v2kv0brf91jqbjm9fflz9if0qsmn-auto-multiple-choice-1.7.0/lib/exec/* | grep -i perl
$ 
```
