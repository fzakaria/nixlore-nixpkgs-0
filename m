From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Sun, 03 May 2026 11:03:08 +0000
Message-ID: <513940.rc3178007883@nixpkgs.nixlore.dev>
In-Reply-To: <513940.rc3173558170@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.rc3173558170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3178007883
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -25,7 +25,7 @@ let
>        version: path:
>        let
>          attrName = if jitSupport then "${version}_jit" else version;
> -        postgresql = buildPostgresql (import path);
> +        postgresql = buildPostgresql (import path { inherit (self) fetchFromGitHub lib; });

I briefly looked into that when writing the PR and it seemed to me that we need `self` when creating the new scope for the package set. I did not look at it in-depth, though.
