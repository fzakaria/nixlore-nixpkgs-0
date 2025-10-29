From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Wed, 29 Oct 2025 17:59:03 +0000
Message-ID: <456256.rc2474422144@nixpkgs.nixlore.dev>
In-Reply-To: <456256.patch.3927778ea97d@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev> <456256.patch.3927778ea97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#discussion_r2474422144
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
> @@ -16,6 +17,10 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-DY/FNtlNQg9Ym6PKo6UqSuWzGC3cDhbNU6MKTDxIaU4=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

Please add a comment.
```suggestion
  # FIXME: we don't support dtrace probe generation on macOS until we have a dtrace build: https://github.com/NixOS/nixpkgs/pull/392918
  patches = lib.optionals stdenv.isDarwin [
```
