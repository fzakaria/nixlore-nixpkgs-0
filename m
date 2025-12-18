From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 14:13:08 +0000
Message-ID: <471851.rc2631260856@nixpkgs.nixlore.dev>
In-Reply-To: <471851.patch.0b271455ecfd@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.patch.0b271455ecfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2631260856
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
> @@ -138,4 +140,32 @@ in
> [...]
> +      "http://broken"
> +    ]
> +    ++ hello.src.urls;
> +    hash = hello.src.outputHash;
> +    postFetch = hello.postFetch or "" + ''
> +      if ! diff -u ${
> +        builtins.toFile "urls-resolved-by-eval" (
> +          lib.concatStringsSep "\n" (lib.concatMap fetchurl.resolveUrl urls) + "\n"

If preferred, we can use [`concatLines`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.concatLines) here:


```suggestion
          lib.concatLines (lib.concatMap fetchurl.resolveUrl urls)
```

Although it renders an empty list differently; currently you render one newline unconditionally, while `concatLines` only adds the trailing newlines when the list has content.
