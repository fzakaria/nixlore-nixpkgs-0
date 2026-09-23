From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lurk: fix license
Date: Wed, 23 Sep 2026 16:02:53 +0000
Message-ID: <565892.rc4084535136@nixpkgs.nixlore.dev>
In-Reply-To: <565892.patch.6002c26317d2@nixpkgs.nixlore.dev>
References: <565892@nixpkgs.nixlore.dev> <565892.patch.6002c26317d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565892#discussion_r4084535136
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lurk/package.nix b/pkgs/by-name/lu/lurk/package.nix
> @@ -36,7 +36,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      changelog = "https://github.com/jakwai01/lurk/releases/tag/v${finalAttrs.version}";
>      description = "Simple and pretty alternative to strace";
>      homepage = "https://github.com/jakwai01/lurk";
> -    license = lib.licenses.agpl3Only;
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.asl20
> +    ];

In that upstream commit, the rust package's license is "MIT OR Apache-2.0", since https://github.com/NixOS/nixpkgs/pull/468378 we can express the OR relation:


```suggestion
    license =
      with lib.licenses;
      OR [
        mit
        asl20
      ];
```
