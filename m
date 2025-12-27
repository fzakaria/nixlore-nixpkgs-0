From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-pass: enable on darwin
Date: Sat, 27 Dec 2025 08:07:21 +0000
Message-ID: <472021.rc2649016502@nixpkgs.nixlore.dev>
In-Reply-To: <472021.patch.ca5cc8379ccf@nixpkgs.nixlore.dev>
References: <472021@nixpkgs.nixlore.dev> <472021.patch.ca5cc8379ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472021#discussion_r2649016502
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/linux.nix b/pkgs/by-name/pr/proton-pass/linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +  lib,
> +  version,
> +  fetchurl,
> +  pname,
> +  meta,
> +}:
> +
> +stdenvNoCC.mkDerivation {

Not sure if this would work with the `callPackage`, but the reason why this was written with a lambda function was to make it easier for people to potentially override the derivation (`stdenvNoCC.mkDerivation (finalAttrs: { ... })`). Is there a reason why you're not using the lambda here?
