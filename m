From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 07:27:56 +0000
Message-ID: <434642.rc2281528173@nixpkgs.nixlore.dev>
In-Reply-To: <434642.patch.0b084fbd7058@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev> <434642.patch.0b084fbd7058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#discussion_r2281528173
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

I think we don't need the whole `rustPlatform'` override now, right? Its only purpose was to override clang.
