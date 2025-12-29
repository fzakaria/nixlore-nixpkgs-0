From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Mon, 29 Dec 2025 20:27:50 +0000
Message-ID: <473362.rc2651724503@nixpkgs.nixlore.dev>
In-Reply-To: <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2651724503
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix b/pkgs/by-name/ya/yazi/flavors/gruvbox-dark/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

The `finalAttrs` pattern is preferred over `rec` (see [comparison](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370) and also the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes)).

```nix
stdenv.mkDerivation (finalAttrs: {
  foo = "hello";
  bar = finalAttrs.foo + " world!";
})
```
