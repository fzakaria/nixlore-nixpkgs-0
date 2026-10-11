From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 14:53:06 +0000
Message-ID: <572812.rc4242007022@nixpkgs.nixlore.dev>
In-Reply-To: <572812.patch.b4855c57ae2b@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev> <572812.patch.b4855c57ae2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812#discussion_r4242007022
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1198,6 +1198,9 @@ They cannot be overridden without rebuilding the package.
>  
>  If dependencies should be resolved at runtime, use `--suffix` to append fallback values to `PATH`.
>  
> +`makeBinaryWrapper` refuses a `--prefix` or `--suffix` value that would introduce an empty segment (an empty value, or a leading, trailing or doubled separator), because many `PATH`-like variables interpret an empty segment as the current directory.
> +For variables where an empty segment is harmless, such as `LUA_PATH` where `;;` stands for the default search path, use `--prefix-unchecked` or `--suffix-unchecked` instead.

Maybe say «useful and safe», not just «harmless»? Not sure.
