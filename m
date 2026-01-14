From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Wed, 14 Jan 2026 22:49:56 +0000
Message-ID: <480095.rc2692347072@nixpkgs.nixlore.dev>
In-Reply-To: <480095.patch.cc4e0f0649ac@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.patch.cc4e0f0649ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2692347072
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -46,7 +46,7 @@ buildDotnetModule (finalAttrs: {
>        ];
>      };
>  
> -    tests.shoko = nixosTests.shoko;
> +    tests = { inherit (nixosTests.shoko) default withPlugins; };

From other tests I've seen this pattern, which is preferable, so we don't have to add each test. This will result in extra nesting, but it shouldn't be a problem.
```suggestion
    tests = { inherit (nixosTests) shoko; };
```
