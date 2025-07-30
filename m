From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasilibc: 22-unstable-2024-10-26 -> 27
Date: Wed, 30 Jul 2025 15:49:26 +0000
Message-ID: <429596.rc2243141263@nixpkgs.nixlore.dev>
In-Reply-To: <429596.r3072221831@nixpkgs.nixlore.dev>
References: <429596@nixpkgs.nixlore.dev> <429596.r3072221831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429596#discussion_r2243141263
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
> @@ -1,24 +1,21 @@
> [...]
>  
> -  src = buildPackages.fetchFromGitHub {
> +  src = fetchFromGitHub {
>      owner = "WebAssembly";
>      repo = "wasi-libc";
> -    rev = "98897e29fcfc81e2b12e487e4154ac99188330c4";
> -    hash = "sha256-NFKhMJj/quvN3mR7lmxzA9w46KhX92iG0rQA9qDeS8I=";
> +    rev = "3f7eb4c7d6ede4dde3c4bffa6ed14e8d656fe93f";

You probably want to use tag attribute instead which generally preferred over `hash = "refs/tags/TAG_NAME";` done in b3cc6b829bc1b1d3ac9510d39927cea6d7c0725e

```suggestion
    tag = "wasi-sdk-${finalAttrs.version}";
```

and that is the why `let ... in ...` is used I think.
