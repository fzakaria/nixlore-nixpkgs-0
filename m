From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 10:56:14 +0000
Message-ID: <473065.rc2646862486@nixpkgs.nixlore.dev>
In-Reply-To: <473065.patch.127761a03265@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.patch.127761a03265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2646862486
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
> @@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication {
>      # Essentially: all tags from 1.40 onwards start with `debian/`,
>      # then the version, and then an optional suffix (usually reserved for backports).
>      # We want to ignore the backport versions, and strip the `debian/` prefix.
> -    extraArgs = [ "--version-regex=(?:debian\/)?(\d+(?:\.\d+)*)(?:[_\+].*)?" ];
> +    extraArgs = [ "--version-regex=(?:debian\\/)?(\\d+(?:\\.\d+)*)(?:[_\\+].*)?" ];

slashes don't need to be escaped, not does + within char groups
```suggestion
    extraArgs = [ "--version-regex=(?:debian/)?(\\d+(?:\\.\\d+)*)(?:[_+].*)?" ];
```
