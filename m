From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Thu, 08 Oct 2026 23:34:32 +0000
Message-ID: <566925.rc4225199053@nixpkgs.nixlore.dev>
In-Reply-To: <566925.rc4204220270@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.rc4204220270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4225199053
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -5,42 +5,97 @@
> [...]
>    pname = "codex";
>    version = "0.160.1";
>  
>    src = fetchFromGitHub {
>      owner = "openai";
>      repo = "codex";
> -    tag = "rust-v${finalAttrs.version}";
> +    rev = finalAttrs.buildCommit;

For fetch, this is not strictly required, but since we already have the commit sha - and we need it to stamp into package metadata because [codex requires a valid sha](https://github.com/openai/codex/blob/d27764b82f7118f674371e6d6e76271d9d606edb/codex-rs/build-info/src/lib.rs#L131-L140), it seems simpler to just use it.
