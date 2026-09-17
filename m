From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Thu, 17 Sep 2026 08:45:36 +0000
Message-ID: <498938.rc4034852905@nixpkgs.nixlore.dev>
In-Reply-To: <498938.rc3389149559@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev> <498938.rc3389149559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#discussion_r4034852905
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -153,18 +141,27 @@ rec {
>              fi
>  
>              echo "#! $interpreterLine" > $out
> -            cat "$contentPath" >> $out
> +            ${
> +              if types.str.check content then ''printf "%s" "$content" >> $out'' else ''cat "$content" >> $out''

> Actually, `content` itself can be a path, right, even without `passAsFile` - which is the check in nix code.

I did wonder if `str.check` would hold true for paths (as string-like values), but it does not. So in the majority of cases, the nix condition would discriminate between strings and paths (unless the path is stringified, e.g. as `"${./foo}"`).

> Also, just to be sure, `test` is a shell builtin as well as `printf`

Indeed:
```
$ type echo
echo is a shell builtin

$ type printf
printf is a shell builtin

$ type test
test is a shell builtin

$ type [
[ is a shell builtin

$ type [[
[[ is a shell keyword

$ bash --version
GNU bash, version 5.3.15(1)-release (x86_64-pc-linux-gnu)
Copyright (C) 2025 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```
---

To be clear, I wasn't blocking on the approach; just asking about pros/cons of different approaches.
