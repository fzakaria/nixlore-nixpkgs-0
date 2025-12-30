From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t2sz: init at 1.1.2
Date: Tue, 30 Dec 2025 00:18:15 +0000
Message-ID: <474976.rc2651978561@nixpkgs.nixlore.dev>
In-Reply-To: <474976.patch.6e5343644c3a@nixpkgs.nixlore.dev>
References: <474976@nixpkgs.nixlore.dev> <474976.patch.6e5343644c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474976#discussion_r2651978561
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t2/t2sz/package.nix b/pkgs/by-name/t2/t2sz/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  zstd,
> +}:
> +
> +stdenv.mkDerivation rec {

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
