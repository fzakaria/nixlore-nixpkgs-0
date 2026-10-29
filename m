From: "jonasgloning" <jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: fix unittest progress output exceeding Hydra log limit
Date: Thu, 29 Oct 2026 06:43:34 +0000
Message-ID: <579992.rc4409429983@nixpkgs.nixlore.dev>
In-Reply-To: <579992.rc4404650695@nixpkgs.nixlore.dev>
References: <579992@nixpkgs.nixlore.dev> <579992.rc4404650695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579992#discussion_r4409429983
X-GitHub-Login: jonasgloning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
> @@ -47,6 +48,19 @@ stdenv.mkDerivation (finalAttrs: {
>      tag = "v${finalAttrs.version}";
>    };
>  
> +  patches = [
> +    # Fix uninitialized terminal width in the unittest progress reporter.
> +    # It padded every progress line to a garbage width when stdin is not a TTY and
> +    # blew up the build log past Hydra's limit.
> +    # Patch is upstream for DuckDB >2.0

The patch is on `main` and on track to land in the bug fix release *after* 2.0, so 2.0.1 mid-November. The patch is still a prerequisite for 2.0.0 afaik.
That was intended as a strictly larger sign; I should have worded this more clearly!
