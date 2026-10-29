From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: fix unittest progress output exceeding Hydra log limit
Date: Thu, 29 Oct 2026 09:07:57 +0000
Message-ID: <579992.rc4410470711@nixpkgs.nixlore.dev>
In-Reply-To: <579992.rc4404650695@nixpkgs.nixlore.dev>
References: <579992@nixpkgs.nixlore.dev> <579992.rc4404650695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579992#discussion_r4410470711
X-GitHub-Login: cameronraysmith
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

I see. Thank you for clarifying.
