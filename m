From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 23:27:02 +0000
Message-ID: <534687.rc3463554859@nixpkgs.nixlore.dev>
In-Reply-To: <534687.patch.d2ff8a9dbcfa@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev> <534687.patch.d2ff8a9dbcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#discussion_r3463554859
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
> @@ -33,10 +38,16 @@ stdenv.mkDerivation (
>      CFLAGS = [
>        "-Isrc"
>        "-O2"
> +    ]
> +    ++ lib.optionals isWasi [

I would use `lib.optional` here instead.
