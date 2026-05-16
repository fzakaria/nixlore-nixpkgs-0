From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 02:08:42 +0000
Message-ID: <519085.rc3251827905@nixpkgs.nixlore.dev>
In-Reply-To: <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.patch.ff92c9d15a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251827905
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -857,13 +853,13 @@ rec {
> [...]
> +    if isPath suffix then
> +      throw ''
>          lib.strings.hasSuffix: The first argument (${toString suffix}) is a path value, but only strings are supported.
> -            There is almost certainly a bug in the calling code, since this function always returns `false` in such a case.
> -            This function also copies the path to the Nix store, which may not be what you want.
> -            This behavior is deprecated and will throw an error in the future.''
> -      (lenContent >= lenSuffix && substring (lenContent - lenSuffix) lenContent content == suffix);
> +        There is almost certainly a bug in the calling code, since this function always returns `false` in such a case.

Not any more it doesn’t.
