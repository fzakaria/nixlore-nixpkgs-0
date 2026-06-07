From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 19:52:20 +0000
Message-ID: <529095.rc3369983133@nixpkgs.nixlore.dev>
In-Reply-To: <529095.rc3369972585@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev> <529095.rc3369972585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#discussion_r3369983133
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -29,25 +33,58 @@ buildGoModule (
> [...]
> +      jq
> +      advancecomp
> +    ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export HOME=$(mktemp -d)

`tinygo`, otherwise it'll try to create the following dir:

```
mkdir /homeless-shelter: permission denied
```
