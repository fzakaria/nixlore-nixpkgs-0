From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-auditable: 0.6.5 -> 0.7.1
Date: Wed, 24 Sep 2025 16:29:34 +0000
Message-ID: <445070.rc2376369390@nixpkgs.nixlore.dev>
In-Reply-To: <445070.rc2373202237@nixpkgs.nixlore.dev>
References: <445070@nixpkgs.nixlore.dev> <445070.rc2373202237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445070#discussion_r2376369390
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
> @@ -10,23 +10,25 @@
> [...]
> +      hash = "sha256-2dAlo+5rwzU2DxsbjBfri/lF6NFIvNeY7gx8we/5aQs=";
>      };
>  
>      checkFlags = [
>        # requires wasm32-unknown-unknown target
>        "--skip=test_wasm"
> +      "--skip=test_proc_macro"
> +      "--skip=test_self_hosting"

This doesn't tell us a lot… there's no point running tests if we just disable them without investigation. Are these failing for reasons we'd expect e.g. to do with the sandbox, or are these failures that should be reported/fixed upstream?
