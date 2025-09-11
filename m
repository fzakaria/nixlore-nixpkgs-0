From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-lsp: init at 0.4.2
Date: Thu, 11 Sep 2025 18:28:29 +0000
Message-ID: <442055.rc2342010297@nixpkgs.nixlore.dev>
In-Reply-To: <442055.patch.4a09f3a1f581@nixpkgs.nixlore.dev>
References: <442055@nixpkgs.nixlore.dev> <442055.patch.4a09f3a1f581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442055#discussion_r2342010297
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "MathiasPius";
> +    repo = "crates-lsp";
> +    tag = "v${version}";
> +    hash = "sha256-s42nWQC2tD7vhQNPdTQNRokwXqeBhELidVYTlos+No0=";
> +  };
> +

As it currently is, overrides would not work properly. 
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "crates-lsp";
  version = "0.4.2";

  src = fetchFromGitHub {
    owner = "MathiasPius";
    repo = "crates-lsp";
    tag = "v${finalAttrs.version}";
    hash = "sha256-s42nWQC2tD7vhQNPdTQNRokwXqeBhELidVYTlos+No0=";
  };

```
