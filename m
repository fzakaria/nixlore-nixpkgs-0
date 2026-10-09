From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Fri, 09 Oct 2026 14:30:38 +0000
Message-ID: <485667.rc4231219552@nixpkgs.nixlore.dev>
In-Reply-To: <485667.rc4177013163@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.rc4177013163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4231219552
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      mit
> +    ];
> +    mainProgram = "tt";
> +    maintainers = with lib.maintainers; [
> +      andrew15-5
> +      tingerrr
> +    ];
> +    platforms = lib.platforms.all; # Should work on most platforms.

```nix
platforms = lib.intersectLists (meta.platforms or lib.platforms.all) rustc.targetPlatforms;
```

Note the parentheses I've added for clarity: Attribute selection with `or` as a fallback has the [highest operator precedence](https://nix.dev/manual/nix/2.32/language/operators). So if you don't set `meta.platforms`, it will become `rustc.targetPlatforms`.
