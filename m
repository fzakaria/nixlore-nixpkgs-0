From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: migrate to by-name, remove unused tclPackages argument
Date: Sat, 23 May 2026 19:03:44 +0000
Message-ID: <507726.rc3293350297@nixpkgs.nixlore.dev>
In-Reply-To: <507726.patch.808e6f2629fe@nixpkgs.nixlore.dev>
References: <507726@nixpkgs.nixlore.dev> <507726.patch.808e6f2629fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507726#discussion_r3293350297
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fossil/package.nix b/pkgs/by-name/fo/fossil/package.nix
> @@ -42,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ed
>    ]
>    ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
> -  ++ lib.optional (!withInternalSqlite) sqlite;
> +  ++ lib.optional (!withInternalSqlite) (sqlite.override { enableDeserialize = true; });

if you evaluate the thing, you'll see it fail (#284351). just remove the override
```suggestion
  ++ lib.optional (!withInternalSqlite) sqlite;
```
