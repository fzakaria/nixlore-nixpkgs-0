From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 15:03:20 +0000
Message-ID: <434642.rc2282675351@nixpkgs.nixlore.dev>
In-Reply-To: <434642.rc2281528173@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev> <434642.rc2281528173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#discussion_r2282675351
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
> @@ -14,10 +14,8 @@
> [...]
> -  # Upstream only works with clang 16, so we're pinning it here to
> -  # avoid future incompatibility.
> +  # Upstream only officially supports Clang 16.
>    # See https://docs.vectorchord.ai/developers/development.html#set-up-development-environment, step 2
> -  clang = clang_16;
>    rustPlatform' = rustPlatform // {
>      bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
>    };

> I think technically it might use Rust’s pinned LLVM version instead without this, but we’re planning to unpin that anyway, so yeah, done. (I didn’t check the build again, though.)

Seems to have evaluated to the same thing, the build was immediate.
