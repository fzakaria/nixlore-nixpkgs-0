From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: 0.8.94 -> 0.8.95
Date: Fri, 14 Aug 2026 13:22:41 +0000
Message-ID: <552592.rc3783965433@nixpkgs.nixlore.dev>
In-Reply-To: <552592.rc3783543429@nixpkgs.nixlore.dev>
References: <552592@nixpkgs.nixlore.dev> <552592.rc3783543429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552592#discussion_r3783965433
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -119,6 +119,9 @@ flutter344.buildFlutterApplication {
>    ];
>  
>    customSourceBuilders = {
> +    sqlcipher_flutter_libs = { src, ... }: src;
> +    sqlite3_flutter_libs = { src, ... }: src;
> +

Modifications were made to `pkgs/development/compilers/dart/package-source-builders` regarding these two packages, but the new version no longer requires them, so they need to be overridden here; logic to fix `pkgs/development/compilers/dart/package-source-builders` exists in other PRs but has not yet been merged.
