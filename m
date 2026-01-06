From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dylib: init at 3.0.1
Date: Tue, 06 Jan 2026 15:30:44 +0000
Message-ID: <476097.rc2665321335@nixpkgs.nixlore.dev>
In-Reply-To: <476097.patch.dd436857ed74@nixpkgs.nixlore.dev>
References: <476097@nixpkgs.nixlore.dev> <476097.patch.dd436857ed74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476097#discussion_r2665321335
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dylib/package.nix b/pkgs/by-name/dy/dylib/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Not required but it's preferred to use `finalAttrs` instead of `rec` nowadays (see #315337).
