From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags when NIX_CFLAGS_COMPILE exists outside of env
Date: Mon, 01 Sep 2025 13:20:07 +0000
Message-ID: <438709.rc2313947248@nixpkgs.nixlore.dev>
In-Reply-To: <438709.patch.a4d7c395b555@nixpkgs.nixlore.dev>
References: <438709@nixpkgs.nixlore.dev> <438709.patch.a4d7c395b555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438709#discussion_r2313947248
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -417,11 +417,19 @@ rec {
> [...]
>      compilerFlags: stdenv:
>      stdenv.override (old: {
> -      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
> -        env = (args.env or { }) // {
> -          NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}";
> -        };
> -      });
> +      mkDerivationFromStdenv = extendMkDerivationArgs old (

This was introduced in https://github.com/NixOS/nixpkgs/pull/135533 and last modified in https://github.com/NixOS/nixpkgs/pull/225929.
