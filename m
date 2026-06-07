From: "Ra77a3l3-jar" <Ra77a3l3-jar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] steelix: fix themes and grammars not being packaged
Date: Sun, 07 Jun 2026 10:31:25 +0000
Message-ID: <524953.c4642221017@nixpkgs.nixlore.dev>
In-Reply-To: <524953@nixpkgs.nixlore.dev>
References: <524953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524953#issuecomment-4642221017
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried refactoring the package like this and seems to work, fell free to use this (if you like it obviously) or if you prefer I can open a new PR.
> 
> ```nix
> {
>   rustPlatform,
>   fetchFromGitHub,
>   lib,
>   helix,
>   helix-unwrapped,
> }:
> let
>   steelix-unwrapped = helix-unwrapped.overrideAttrs (
>     finalAttrs: _: {
>       pname = "steelix-unwrapped";
>       version = "0-unstable-2026-05-21";
> 
>       src = fetchFromGitHub {
>         owner = "mattwparas";
>         repo = "helix";
>         rev = "4d86612df48447088ef4190bf503fd54a7562aa9";
>         hash = "sha256-qAUODNxHM9K6CrRCFgfBcbqzRd+YHiWn9fEfmIzrohA=";
>       };
> 
>       cargoDeps = rustPlatform.fetchCargoVendor {
>         inherit (finalAttrs) src pname version;
>         hash = "sha256-6bu8sIM4So3AbnHHYbh8uu+rEB4IjMQjDgh7/AkLQs0=";
>       };
> 
>       cargoBuildFlags = [
>         "--package"
>         "helix-term"
>         "--features"
>         "steel,git"
>       ];
> 
>       patches = [ ];
>       doInstallCheck = false;
>     }
>   );
> in
> (helix.override {
>   helix-unwrapped = steelix-unwrapped;
> }).overrideAttrs
>   (
>     _: previousAttrs: {
>       pname = "steelix";
> 
>       meta = previousAttrs.meta // {
>         description = "Helix editor with Steel (Scheme) scripting support";
>         longDescription = ''
>           Steelix is a fork of the Helix editor with Steel (Scheme) scripting support.
>         '';
>         homepage = "https://github.com/mattwparas/helix";
>         changelog = "https://github.com/mattwparas/helix/blob/${steelix-unwrapped.src.rev}/CHANGELOG.md";
>         maintainers = with lib.maintainers; [
>           Ra77a3l3-jar
>         ];
>       };
> 
>       passthru = previousAttrs.passthru // {
>         updateScript = ./update.sh;
>       };
>     }
>   )
> ```
Thanks for the refactor.  If you want we can close this PR and merge the changes into #527139 together with the dylib fix, so we keep everything in a single PR and simplify review. Let me know if you prefer to keep them separate
