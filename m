From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Mark most BE Linux targets unsupported
Date: Fri, 26 Dec 2025 09:52:19 +0000
Message-ID: <473938.rc2647939110@nixpkgs.nixlore.dev>
In-Reply-To: <473938.patch.0f5f8725586c@nixpkgs.nixlore.dev>
References: <473938@nixpkgs.nixlore.dev> <473938.patch.0f5f8725586c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473938#discussion_r2647939110
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -556,7 +556,12 @@ let
> [...]
>          license = lib.licenses.mit;
>          maintainers = with lib.maintainers; [ aduh95 ];
> +        # https://github.com/nodejs/node/blob/732ab9d658e057af5191d4ecd156d38487509462/BUILDING.md#platform-list
>          platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd;
> +        # Only supported BE Linux arch is s390x
> +        badPlatforms = lib.lists.filter (platform: !lib.lists.elem platform [ "s390x-linux" ]) (
> +          lib.lists.intersectLists lib.platforms.linux lib.platforms.bigEndian
> +        );

Just in case if you want to try something new and less ugly:

```suggestion
platforms = with lib.systems.inspect; patternLogicalAnd [ patterns.isLinux patterns.isDarwin patterns.isFreeBSD ] [ patterns.isLittleEndian patterns.isS390x ];
```
