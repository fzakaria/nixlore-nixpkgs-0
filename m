From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Fri, 01 May 2026 14:29:39 +0000
Message-ID: <513940.rc3173558170@nixpkgs.nixlore.dev>
In-Reply-To: <513940.patch.4160692646ef@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.patch.4160692646ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3173558170
X-GitHub-Login: Ma27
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

Is there any good reason left that I'm forgetting / not seeing on why we have this weird `self` construct here?

Doesn't have to be done in this PR, but I wonder if we can replace this with a normal callPackage interface by now.
