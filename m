From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 02:07:16 +0000
Message-ID: <519085.rc3251826355@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251826355
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1314,17 +1314,19 @@ rec {
> [...]
>    toShellVar =
> -    name: value:
> -    lib.throwIfNot (isValidPosixName name) "toShellVar: ${name} is not a valid shell variable name" (
> +    name:
> +    if (!isValidPosixName name) then
> +      throw "toShellVar: ${name} is not a valid shell variable name"
> +    else
> +      value:

This is technically a breaking strictness change for e.g. `builtins.seq (toShellVar "$") true`, though it’s surely fine. (It could technically be avoided with e.g. `let name' = if !isValidPosixName name then throw … else name; in value: …`, but that’s likely not worth it.)
