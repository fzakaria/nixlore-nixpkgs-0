From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: fix passAsFile
Date: Tue, 11 Aug 2026 12:31:42 +0000
Message-ID: <532760.rc3757940471@nixpkgs.nixlore.dev>
In-Reply-To: <532760.patch.aa4e493e6f97@nixpkgs.nixlore.dev>
References: <532760@nixpkgs.nixlore.dev> <532760.patch.aa4e493e6f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532760#discussion_r3757940471
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -194,7 +194,11 @@ lib.extendMkDerivation {
>            builtins.attrValues pubspecLockData.dependencySources;
>  
>        preConfigure = args.preConfigure or "" + ''
> -        ln -sf "$pubspecLockFilePath" pubspec.lock
> +        if [ -z "$pubspecLockFilePath" ]; then
> +          echo "$pubspecLockFile" | yq -o yaml . > pubspec.lock

Using `printf "%s" "$pubspecLockFile"` instead of `echo` should prevent possible future issues with argument length.

Ideally the use of `passAsFile` should be removed completely to move towards `__structuredAttrs` being enabled by default.
